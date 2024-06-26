import traceback
    
class Runner:
    def main(self, step):
        """任务执行器"""
        step['actual'] = 1111
        try:
            assert step['exp']==step['actual'],'预期与实际值不相等'
            step['result'] = '0'
        except:
            step['result'] = '1'
            step['detail'] =  step['detail'] + traceback.format_exc()
        return step