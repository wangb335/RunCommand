#!/bin/bash
#********************************************************
#Author: Archangel
#Description: 
#Date: 2025-09-01 19:35:29
#LastEditTime: 2025-09-01 19:35:29
#FilePath: RunCommand.sh
#LastEditors: Archangel
#********************************************************
# 飞书机器人地址
FeiShu_url="https://open.feishu.cn/open-apis/bot/v2/hook/d24b4dca"

# 日志配置
LOGROOT="${LOGROOT:-/tmp}"
LOGDIR="$(mktemp -d -p "$LOGROOT" longtask-XXXXXXXXXX)"
RUNTIME_LOG="${LOGDIR}/runtime.log"
STDOUT_LOG="${LOGDIR}/stdout.log"
STDERR_LOG="${LOGDIR}/stderr.log"

Notes="\n本机ip地址:【$(hostname -I)】\n脚本文件:【$(
    cd $(dirname $0)
    pwd
)/$(basename ${0})】"

USE_TTY=1
RunTimes="${LOGDIR}/time"
########################################################################
#发送飞书卡片消息函数
FeiShu() {
    # 构建 JSON 数据
    json_data=$(
        cat <<EOF
{
    "msg_type": "interactive",
    "card": {
        "config": {
            "update_multi": true
        },
        "i18n_elements": {
            "zh_cn": [
                {
                    "tag": "column_set",
                    "flex_mode": "none",
                    "horizontal_spacing": "8px",
                    "horizontal_align": "left",
                    "columns": [
                        {
                            "tag": "column",
                            "width": "weighted",
                            "vertical_align": "top",
                            "vertical_spacing": "8px",
                            "elements": [
                                {
                                    "tag": "markdown",
                                    "content": "**\u23F0开始时间：**\n**${StartTimes}**",
                                    "text_align": "left",
                                    "text_size": "normal"
                                }
                            ],
                            "weight": 1
                        },
                        {
                            "tag": "column",
                            "width": "weighted",
                            "vertical_align": "top",
                            "vertical_spacing": "8px",
                            "elements": [
                                {
                                    "tag": "markdown",
                                    "content": "**\uD83D\uDCC5结束时间：**\n**${EndTimes}**",
                                    "text_align": "left",
                                    "text_size": "normal"
                                }
                            ],
                            "weight": 1
                        }
                    ],
                    "margin": "16px 0px 0px 0px"
                },
                {
                    "tag": "column_set",
                    "flex_mode": "none",
                    "horizontal_spacing": "8px",
                    "horizontal_align": "left",
                    "columns": [
                        {
                            "tag": "column",
                            "width": "weighted",
                            "vertical_align": "top",
                            "vertical_spacing": "8px",
                            "elements": [
                                {
                                    "tag": "markdown",
                                    "content": "**\uD83D\uDC09运行命令：**\n**[<font color='${TitleColor}'>${tomcat-nc}</font>]**",
                                    "text_align": "left",
                                    "text_size": "normal"
                                }
                            ],
                            "weight": 1
                        },
                        {
                            "tag": "column",
                            "width": "weighted",
                            "vertical_align": "top",
                            "vertical_spacing": "8px",
                            "elements": [
                                {
                                    "tag": "markdown",
                                    "content": "**\uD83D\uDD25运行耗时：**\n**${RunTime}**",
                                    "text_align": "left",
                                    "text_size": "normal"
                                }
                            ],
                            "weight": 1
                        }
                    ],
                    "margin": "16px 0px 0px 0px"
                },
                {
                    "tag": "column_set",
                    "flex_mode": "none",
                    "horizontal_spacing": "8px",
                    "horizontal_align": "left",
                    "columns": [
                        {
                            "tag": "column",
                            "width": "weighted",
                            "vertical_align": "top",
                            "vertical_spacing": "8px",
                            "elements": [
                                {
                                    "tag": "markdown",
                                    "content": "**\uD83D\uDCDD运行日志：**\n**${RunLogs}**",
                                    "text_align": "left",
                                    "text_size": "normal"
                                }
                            ],
                            "weight": 1
                        },
                        {
                            "tag": "column",
                            "width": "weighted",
                            "vertical_align": "top",
                            "vertical_spacing": "8px",
                            "elements": [
                                {
                                    "tag": "markdown",
                                    "content": "**\ud83d\ude08退出码：**\n**[<font color='${TitleColor}'>${RunCode}</font>]**",
                                    "text_align": "left",
                                    "text_size": "normal"
                                }
                            ],
                            "weight": 1
                        }
                    ],
                    "margin": "16px 0px 0px 0px"
                },
                {
                    "tag": "hr"
                },
                {
                    "tag": "markdown",
                    "content": "\uD83D\uDC38${LogsText}\n\uD83C\uDF08<at id=all></at>",
                    "text_align": "left",
                    "text_size": "normal"
                },
                {
                    "tag": "hr"
                },
                {
                    "tag": "note",
                    "elements": [
                        {
                            "tag": "plain_text",
                            "content": "${Notes}"
                        }
                    ]
                }
            ]
        },
        "i18n_header": {
            "zh_cn": {
                "title": {
                    "tag": "plain_text",
                    "content": "\uD83D\uDCA5${Title}\uD83D\uDCA5"
                },
                "subtitle": {
                    "tag": "plain_text",
                    "content": "\uD83D\uDD14${SubTitle}"
                },
                "template": "${TitleColor}"
            }
        }
    }
}
EOF
    )

    # 发送请求
    curl -s -X POST "${FeiShu_url}" -H 'Content-Type: application/json' -d "${json_data}"
}

run() {
    if [[ $USE_TTY -ne 0 ]]; then
        declare -a cmd=("$@")
        {
            echo "#!$BASH"
            declare -p cmd
            echo 'exec "${cmd[@]}"'
        } >"${LOGDIR}/command.sh"

        chmod +x "${LOGDIR}/command.sh"
        {
            time script -e -c "${LOGDIR}/command.sh" -t "${STDOUT_LOG}" "${STDERR_LOG}"
        } 2>"${RunTimes}"
    else
        {
            time {
                "$@" >"${STDOUT_LOG}" 2>"${STDERR_LOG}"
            }
        } 2>"${RunTimes}"
    fi
    return $?
}

StartTimes="$(date "+%Y-%m-%d %H:%M:%S.%N" | cut -b 1-23)"
run "$@"
CODE=$?
EndTimes="$(date "+%Y-%m-%d %H:%M:%S.%N" | cut -b 1-23)"

if [ ${CODE} -eq '0' ]; then
    Title="命令【${@}】运行完成"
    TitleColor="blue"
else
    Title="命令【${@}】运行失败"
    TitleColor="red"
fi

SubTitle="运行命令[${@}]返回码为[${CODE}]"
RunCode="${CODE}"
tomcat-nc="${@}"

if [[ -f "${STDERR_LOG}" ]]; then
    LogsText=$(cat "${STDOUT_LOG}" "${STDERR_LOG}" | sed ':a;N;$!ba;s/\n/\\n/g;s/^\s*//g;s/"/\\"/g;s/\r//g')
    LogsText=$(echo -n $(echo ${LogsText}))
else
    LogsText=$(cat "${STDOUT_LOG}" | sed ':a;N;$!ba;s/\n/\\n/g;s/^\s*//g;s/"/\\"/g;s/\r//g')
    LogsText=$(echo -n $(echo ${LogsText}))
fi

RunTime="$(cat ${RunTimes} | awk 'NR==1 {print $1}') 秒"
RunLogs="${STDOUT_LOG}"
FeiShu
exit $CODE
