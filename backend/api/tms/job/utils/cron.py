from apscheduler.triggers.cron import CronTrigger


class RichCronTigger(CronTrigger):
    @classmethod
    def from_crontab(cls, expr, timezone=None):
        """
        Create a :class:`~CronTrigger` from a standard crontab expression.

        See https://en.wikipedia.org/wiki/Cron for more information on the format accepted here.

        :param expr:second, minute, hour, day of month, month, day of week, year
        :param datetime.tzinfo|str timezone: time zone to use for the date/time calculations (
            defaults to scheduler timezone)
        :return: a :class:`~CronTrigger` instance

        """
        values = expr.split()
        if (len(values) == 0):
            return None
        else:
            if (len(values) < 7):
                raise ValueError(
                    'Cron表达式错误; 期望参数不少于 7 个，实际为 {} 个'.format(len(values)))

            return cls(second=values[0], minute=values[1], hour=values[2], day=values[3], month=values[4],
                       week=values[5], year=values[6], timezone=timezone)
