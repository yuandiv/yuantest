"""
独立嵌入模型服务
启动后提供 OpenAI 兼容的 /v1/embeddings 接口
用法: python embedding_server.py
"""

import json
import logging
import os
from pathlib import Path
from http.server import HTTPServer, BaseHTTPRequestHandler

import numpy as np

logging.basicConfig(level=logging.INFO, format='[%(asctime)s] %(message)s')
logger = logging.getLogger('embed_server')

# 模型路径
MODEL_DIR = Path(__file__).resolve().parent / 'data' / 'models' / 'bge-small-zh-v1.5'
ONNX_PATH = MODEL_DIR / 'model.onnx'
TOKENIZER_PATH = MODEL_DIR / 'tokenizer.json'

_session = None
_tokenizer = None


def load_model():
    global _session, _tokenizer
    if _session is not None:
        return _session, _tokenizer

    import onnxruntime
    _session = onnxruntime.InferenceSession(
        str(ONNX_PATH),
        providers=['CPUExecutionProvider'],
    )

    from tokenizers import Tokenizer
    _tokenizer = Tokenizer.from_file(str(TOKENIZER_PATH))

    logger.info(f'模型加载成功: {ONNX_PATH}')
    return _session, _tokenizer


def embed(texts):
    """批量嵌入并返回 [[vec], ...]"""
    session, tokenizer = load_model()
    all_embs = []

    for i in range(0, len(texts), 25):
        batch = texts[i:i + 25]
        encoding = tokenizer.encode_batch(batch, add_special_tokens=True)
        # 截断到模型最大长度 512（bge-small-zh-v1.5 的限制）
        max_len = min(max(len(e.ids) for e in encoding), 512)

        input_ids = np.zeros((len(batch), max_len), dtype=np.int64)
        attention_mask = np.zeros((len(batch), max_len), dtype=np.int64)
        token_type_ids = np.zeros((len(batch), max_len), dtype=np.int64)

        for j, e in enumerate(encoding):
            ids = e.ids[:max_len]
            length = len(ids)
            input_ids[j, :length] = ids
            attention_mask[j, :length] = 1

        outputs = session.run(None, {
            'input_ids': input_ids,
            'attention_mask': attention_mask,
            'token_type_ids': token_type_ids,
        })

        pooler = outputs[1] if len(outputs) > 1 else outputs[0]
        if pooler.ndim == 3:
            pooler = pooler[:, 0, :]

        for emb in pooler:
            norm = np.linalg.norm(emb)
            if norm > 0:
                emb = emb / norm
            all_embs.append(emb.tolist())

    return all_embs


class EmbeddingHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == '/v1/models':
            self._json({
                'object': 'list',
                'data': [{
                    'id': 'BAAI/bge-small-zh-v1.5',
                    'object': 'model',
                    'created': 1,
                    'owned_by': 'local',
                }],
            })
        elif self.path == '/':
            self._json({'status': 'ok', 'model': 'BAAI/bge-small-zh-v1.5'})
        else:
            self._json({'error': 'not found'}, 404)

    def do_POST(self):
        if self.path == '/v1/embeddings':
            length = int(self.headers.get('Content-Length', 0))
            body = json.loads(self.rfile.read(length))
            texts = body.get('input', [])
            if isinstance(texts, str):
                texts = [texts]

            try:
                logger.info(f'收到嵌入请求: {len(texts)} 段文本')
                vectors = embed(texts)
                data = [
                    {'object': 'embedding', 'index': i, 'embedding': vec}
                    for i, vec in enumerate(vectors)
                ]
                self._json({'object': 'list', 'data': data})
            except Exception as e:
                import traceback
                tb = traceback.format_exc()
                logger.error(f'嵌入失败:\n{tb}')
                self._json({'error': str(e), 'detail': tb[-500:]}, 500)
        else:
            self._json({'error': 'not found'}, 404)

    def _json(self, data, code=200):
        body = json.dumps(data, ensure_ascii=False).encode()
        self.send_response(code)
        self.send_header('Content-Type', 'application/json')
        self.send_header('Content-Length', str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, fmt, *args):
        logger.info(f'{self.client_address[0]} - {fmt % args}')


def main():
    host = os.environ.get('HOST', '0.0.0.0')
    port = int(os.environ.get('PORT', '5000'))

    # 预加载模型
    logger.info('正在加载嵌入模型 BAAI/bge-small-zh-v1.5 ...')
    try:
        load_model()
        logger.info(f'模型就绪！启动服务: http://{host}:{port}')
        logger.info(f'接口: POST /v1/embeddings (兼容 OpenAI 格式)')
    except Exception as e:
        logger.error(f'模型加载失败: {e}')
        return

    server = HTTPServer((host, port), EmbeddingHandler)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        logger.info('服务停止')
        server.server_close()


if __name__ == '__main__':
    main()
