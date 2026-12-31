#!/data/data/com.termux/files/usr/bin/bash
# ---------------------------------------------------------------------------------------------------
# 作用：删除一个或多个group_title的所有资源（需要写全名称,或者通过".*"通配符模糊匹配。例如".*联通.*组播",下面包含了"河南联通·组播"|"山西联通·组播"|"河北联通·组播"）
# ---------------------------------------------------------------------------------------------------
remove_group_title (){
  REMOVE_GROUP_TITLE=(   \
     # 固定正常组
     '日职丙'             \
     '日职乙'             \
     '💎地方台直播'       \
     '👶🏻少儿直播'         \
     '📻广播直播'         \
     'Twitch直播'         \
     'TikTok直播'         \
     '中女甲'             \
     '印班超'             \
     '来疯直播'           \
     '酷狗直播'           \
     'Ai直播'             \
     'CloudFlare直播'     \
     '繁体·🔮港澳台直播'  \
     '广东频道' \
     '湖南频道' \
     '浙江频道' \
     '江苏频道' \
     '北京频道' \
     '上海频道' \
     '安徽频道' \
     '江西频道' \
     '湖北频道' \
     '河南频道' \
     '重庆频道' \
     '四川频道' \
     '山东频道' \
     '福建频道' \
     '广西频道' \
     '贵州频道' \
     '云南频道' \
     '甘肃频道' \
     '西藏频道' \
     '新疆频道' \
     '天津频道' \
     '山西频道' \
     '陕西频道' \
     '青海频道' \
     '宁夏频道' \
     '内蒙古频道'  \
     '辽宁频道'    \
     '吉林频道'    \
     '黑龙江频道'  \
     '河北频道'    \
     '海南频道'    \
     '央卫视频道'  \
     '4K·卫视4K频' \
     '央视频·央视频道' \
     '央视频·卫视频道' \
     '央卫·央视频道'   \
     '央卫·卫视频道'   \
     '国内·央视频道'   \
     '国内·卫视频道'   \
     '咪咕·央视'      \
     '咪咕·卫视'      \
     '咪咕·央卫'      \
     # 通配符模糊过滤国外地区组，会全部删掉
     '奥地利.*'       \
     '孟加拉.*'       \
     '智利.*'         \
     '哥斯达黎加.*'   \
     '埃及.*'         \
     '西班牙.*'       \
     '芬兰.*'         \
     '印度尼西亚.*'   \
     '印度.*'         \
     '日本.*'         \
     '韩国.*'         \
     '老挝.*'         \
     '斯里兰卡.*'     \
     '墨西哥.*'       \
     '马来.*'         \
     '尼日利亚.*'     \
     '荷兰.*'         \
     '卡塔尔.*'       \
     '俄罗斯.*'       \
     '新加坡.*'       \
     '泰国.*'         \
     '塔吉克斯坦.*'    \
     '土耳其.*'       \
     '美国.*'         \
     '乌兹别克斯坦.*'  \
     '南非.*'         \
     '马来西亚.*'     \
     '伊拉克.*'       \
     '越南.*'         \
     '缅甸.*'         \
     '印尼.*'         \
     '朝鲜.*'         \
     '蒙古国.*'       \
     '菲律宾.*'       \
     '柬埔寨.*'       \
     '尼泊尔.*'       \
     '法国.*'       \
     '德国.*'       \
     '海地.*'       \
     '也门.*'       \
     '乍得.*'       \
     '牙买加.*'     \
     '佛得角.*'     \
     '津巴布韦.*'   \
     # 通配符模糊匹配不需要的组，会全部删除掉
     '央视频.*'     \
     '稳定源.*'     \
     '华视·.*'      \
     '央卫视·.*'    \
     '咪视界.*'     \
     '内网.*'       \
     'ITV.*'        \
     'BestTV.*'     \
     'NewTV.*'      \
     '.*音乐直播'    \
     '.*联通·组播'   \
     '.*电信·组播'   \
  )
  echo "删除不需要的group-title..."
  SED_COMMAND_ENV=""
  for ONLY_GROUP_TITLE in ${REMOVE_GROUP_TITLE[@]}
  do
    GET_COMPLETE_GROUP_TITLE_INFO=$(grep -Po "group-title=\".*?${ONLY_GROUP_TITLE}.*?\"" ${MY_SOURCE_FILE_NAME} |sort|uniq)
    if [[ ! -z ${GET_COMPLETE_GROUP_TITLE_INFO} ]];then
       #for ONLY_GET_COMPLETE_GROUP_TITLE_INFO in ${GET_COMPLETE_GROUP_TITLE_INFO[@]}
       #do
       #    echo "      删除 ${ONLY_GET_COMPLETE_GROUP_TITLE_INFO}"
       #done
       while read ONLY_GET_COMPLETE_GROUP_TITLE_INFO
       do
               echo "      删除 ${ONLY_GET_COMPLETE_GROUP_TITLE_INFO}"
       done <<< ${GET_COMPLETE_GROUP_TITLE_INFO[@]}
    fi
    ALL_DEL_GROUP_TITLE_NUM=$(grep -En "group-title=\".*${ONLY_GROUP_TITLE}.*\"" ${MY_SOURCE_FILE_NAME}|awk -F ":" '{print $1}')
    for ONLY_DEL_GROUP_TITLE_NUM in ${ALL_DEL_GROUP_TITLE_NUM[@]}
    do
      DEL_GROUP_TITLE_TO_ADDRESS_NUM=`echo $((${ONLY_DEL_GROUP_TITLE_NUM} + 1))`
      SED_COMMAND_ENV+=" -e ${ONLY_DEL_GROUP_TITLE_NUM},${DEL_GROUP_TITLE_TO_ADDRESS_NUM}d"
    done
  done
  if [[ ! -z ${SED_COMMAND_ENV} ]];then
    sed -i ${SED_COMMAND_ENV} ${MY_SOURCE_FILE_NAME}
  else
    echo "本次没有匹配到需要删除的group-title."
  fi
}

# ---------------------------------------------------------------------------------------------------
# 转换文件为unix格式，避免文件有乱码格式
# ---------------------------------------------------------------------------------------------------
dos2unix_file (){
  DOS2UNIX_FILE=$1
  if [[ -z $DOS2UNIX_FILE ]];then
    echo '缺失想要转换为unix格式的文件，请检查' && exit 4
  else
    dos2unix ${DOS2UNIX_FILE}
  fi
}

# ---------------------------------------------------------------------------------------------------
# 单独删除(某一个group-title里面)某一个/多个喜欢的节目[目前此功能在脚本中取消了]
# ---------------------------------------------------------------------------------------------------
del_tv_to_group_title (){
  DEL_MY_ZIDINGYI_GROUP_TITLE=$1
  if [[ -z $DEL_MY_ZIDINGYI_GROUP_TITLE ]];then
    echo '缺失删除自定义group-title不喜欢节目参数 ${自定义group-title}，用法错误' && exit 4
  fi
  DEL_NOT_LOVE_TV_LIST=(\
      ,.*频道           \
      ,.*综合           \      
      ,CGTN.*           \
      ,CETV.*          \
      ,山东教育         \
  )
  echo "单独在我自定义的group-title中删除不喜欢的节目..."
  SED_DEL_COMMAND_ENV=""
  for ONLY_DELE_NOT_LOVE_TV in ${DEL_NOT_LOVE_TV_LIST[@]}
  do
    DELE_TV_ALL_INFO=$(grep -En "group-title=\"${DEL_MY_ZIDINGYI_GROUP_TITLE}\"" ${MY_SOURCE_FILE_NAME}| \
                       grep -E "${ONLY_DELE_NOT_LOVE_TV}"|awk -F "," '{print $NF}'|sort|uniq)
    for DELE_TV_INFO in ${DELE_TV_ALL_INFO[@]}
    do
        if [[ ! -z ${DELE_TV_INFO} ]];then
            echo "      删除频道 ${DELE_TV_INFO}"
        fi
    done
    GET_DEL_ALL_TV_NUM=$(grep -En "group-title=\"${DEL_MY_ZIDINGYI_GROUP_TITLE}\"" ${MY_SOURCE_FILE_NAME}| \
                         grep -E "${ONLY_DELE_NOT_LOVE_TV}"|awk -F ":" '{print $1}')
    for DEL_TV_NUM in ${GET_DEL_ALL_TV_NUM[@]}
    do
      if [[ ! -z ${DEL_TV_NUM} ]];then
          DEL_TV_NUM_ADD_1=`echo $((${DEL_TV_NUM} + 1))`
          SED_DEL_COMMAND_ENV+=" -e ${DEL_TV_NUM},${DEL_TV_NUM_ADD_1}d"
      fi
    done
  done
  sed  -i ${SED_DEL_COMMAND_ENV} ${MY_SOURCE_FILE_NAME}
}

# ---------------------------------------------------------------------------------------------------
# 作用： 清理某一个文件中某个group-title组 - 失效或者卡顿的源 - 支持并行检测
# ---------------------------------------------------------------------------------------------------
# 清理某一个文件中某个group-title组失效的url 【使用方法：del_failure_url "kl.txt" "组"】
# 注意：删除直线需要执行一次备份命令
#      echo "清理${file}文件${zu}组中失效的url，过程较长请耐心等待。。。。。。"
#      cp -rp "kl.txt" "kl.txt.del_failure.bak
#      del_failure_url "kl.txt" "组1"
#      del_failure_url "kl.txt" "组2"
#      echo "清理${file}文件${zu}组中失效的url，过程较长请耐心等待。。。。。。"
#      cp -rp "test.txt" "test.txt.del_failure.bak
#      del_failure_url "test.txt" "组1"
#      del_failure_url "test.txt" "组2"
del_failure_url(){
    # 最大ffmpeg命令 并行检测数量
    MAX_P='15'
    DEL_FAILURE_URL_FILE=$1
    DEL_FAILURE_URL_GROUP=$2
    TEST_URL_TMP_RESULT='testUrlTmpResult.txt'
    FFMPEG_INFODIR="ffmpeg-info"
    [[ $(ls -d ${FFMPEG_INFODIR} >/dev/null 2>&1) ]] || mkdir -p ${FFMPEG_INFODIR}
    [[ $(ls ${FFMPEG_INFODIR}) ]] && rm -f ${FFMPEG_INFODIR}/*
    echo '' >${TEST_URL_TMP_RESULT}
    CAT_ALL_URL_LIST=$(grep -En ${DEL_FAILURE_URL_GROUP} -A1  ${DEL_FAILURE_URL_FILE} |grep -E "[0-9]+-http")
    while read line
    do
        # 并发上限等待
        # jobs -p： 列出当前 shell 后台所有子任务 PID
        while (( $(jobs -p | wc -l) >= MAX_P )); do
            sleep 1
        done
    
        (
            DEL_FAILURE_URL_HANGNUM=$(echo "$line"|awk -F "-http" '{print $1}')
            CURL_URL=$(echo "$line"|awk -F "-http" '{print "http"$NF}')
            DELTVNUMDEL_1=`echo $((${DEL_FAILURE_URL_HANGNUM} - 1))`
            TEMP_FILE="${FFMPEG_INFODIR}/${DELTVNUMDEL_1}.tmp"
            #curl -f -s -m 1 $CURL_URL -o /dev/null
            # 下面的ffmpeg命令作用：拉取这个直播地址，尝试解码 5 秒钟，只看能不能正常读流、有没有报错，不保存视频文件。
            # ✅ 适合批量检测直播源存活、是否花屏、是否断流。
            # -t 5： 限定读取时长 5 秒，到时间自动停止。用来短时间压测源是否能正常解码、是否卡顿。
            # 注意： `while read line` 是靠 stdin 读取行；当循环内运行 ffmpeg，ffmpeg 会抢 stdin，把剩下的行数据吞掉，直接导致循环异常、只跑一次或者随机少行。
            #       解决方法： 给 ffmpeg 加上 `-nostdin`参数即可
            #timeout 8 ffmpeg -hide_banner -loglevel warning -user_agent Mozilla/5.0 -nostdin -i "${CURL_URL}" -t 5 -f null -  >/dev/null 2>&1
            timeout 12 ffmpeg -hide_banner -loglevel warning -user_agent Mozilla/5.0 -nostdin -i "${CURL_URL}" -t 10 -f null - -progress ${TEMP_FILE} >/dev/null 2>&1
            
            ret=$?
            # 返回值不为0，地址无法访问
            if [[ $ret -ne 0 ]];then
                TV_INFO=$(sed -n "${DELTVNUMDEL_1}p" ${DEL_FAILURE_URL_FILE}|awk -F "," '{print $NF}')
                echo "      删除${DEL_FAILURE_URL_GROUP}组：${TV_INFO}，${CURL_URL}"
                echo "-e ${DELTVNUMDEL_1},${DEL_FAILURE_URL_HANGNUM}d" >> "$TEST_URL_TMP_RESULT"
            else
                # 获取解码速度
                # =1.0x：刚好持平，解码速度 = 播放速度
                # >1.0x：处理比播放快，有富余缓冲，不容易卡
                # <1.0x：处理跟不上播放节奏，持续小于 1，缓冲区会慢慢耗尽 → 播放器转圈卡顿
                FFMPEG_SPEED=$(grep "^speed=" ${TEMP_FILE} | tail -n1 | cut -d= -f2 | sed 's/x//')
                # 获取信息判断是否丢帧：=0没有丢帧，画面连续。只要>0丢帧一定会卡
                DROP_FRAMES=$(grep "^drop_frames=" ${TEMP_FILE} | tail -n1 | cut -d= -f2)
                if [[ ${DROP_FRAMES} > 0 ]];then
                   # 丢帧，一定卡
                   TV_INFO=$(sed -n "${DELTVNUMDEL_1}p" ${DEL_FAILURE_URL_FILE}|awk -F "," '{print $NF}')
                   echo "      删除${DEL_FAILURE_URL_GROUP}组：${TV_INFO}，${CURL_URL}"
                   echo "-e ${DELTVNUMDEL_1},${DEL_FAILURE_URL_HANGNUM}d" >> "$TEST_URL_TMP_RESULT"
                elif [[ ${FFMPEG_SPEED} < 1.1 ]];then
                   # 解码速度跟不上，视频也会卡
                   TV_INFO=$(sed -n "${DELTVNUMDEL_1}p" ${DEL_FAILURE_URL_FILE}|awk -F "," '{print $NF}')
                   echo "      删除${DEL_FAILURE_URL_GROUP}组：${TV_INFO}，${CURL_URL}"
                   echo "-e ${DELTVNUMDEL_1},${DEL_FAILURE_URL_HANGNUM}d" >> "$TEST_URL_TMP_RESULT"
                fi
            fi
            rm -f ${TEMP_FILE}
        ) &
    done <<< "$CAT_ALL_URL_LIST"
    # 在这里卡住！等上面所有后台ffmpeg全部跑完【直接写 `wait` 不带参数，等待当前会话所有后台任务结束】
    wait
    #[[ $(ls ${FFMPEG_INFODIR}) ]] && rm -f ${FFMPEG_INFODIR}/*
    # 上面所有后台进程全部跑完，读取文件全部内容
    READ_RAW=$(< ${TEST_URL_TMP_RESULT})
    # 删除上面读取出内容变量所有换行、空格
    CLEAN_READ_RAW=${READ_RAW//[[:space:]]/}
    # 如果有内容则执行sed
    if [[ ! -z "${CLEAN_READ_RAW}" ]];then
        SEDDELCOMMANDENV=$(cat ${TEST_URL_TMP_RESULT}|tr -s '\n' ' ')
        sed -i ${SEDDELCOMMANDENV} ${DEL_FAILURE_URL_FILE}
        echo "      ====$(date '+%Y%m%d %H:%M:%S') - 全部检测完毕 ===="
    fi
}

# ---------------------------------------------------------------------------------------------------
# 单独添加某一个/多个喜欢的节目到某一个group-title里面(在选定group-title最下面添加)
# ---------------------------------------------------------------------------------------------------
add_tv_to_group_title (){
  ADD_MY_ZIDINGYI_GROUP_TITLE=$1
  if [[ -z $ADD_MY_ZIDINGYI_GROUP_TITLE ]];then
    echo '缺失添加喜欢节目到自定组名参数，用法错误' && exit 4
  fi
  # 获取kl.txt我的自定义组中最后一个卫视的行号
  HANG_NUM=$(grep -En "group-title=\"${ADD_MY_ZIDINGYI_GROUP_TITLE}\"" ${MY_SOURCE_FILE_NAME}| \
             grep -E ",.*卫视" |tail -1|awk -F ":" '{print $1}')
  HANG_NUM_ADD_1=`echo $((${HANG_NUM} + 1))`
  ADD_LOVE_TV_LIST=(   \
      ,CHC家庭影院    \
      ,CHC动作电影    \
      ,CHC影迷电影    \
      ,凤凰中文       \
      ,凤凰香港       \
      ,凤凰资讯       \
  )
  # 确保此文件为空
  if [ -f ${MYLOVETV_1} ];then
     rm -f ${MYLOVETV_1}*
  fi
  echo "单独添加喜欢的节目到我自定义的group-title中..."
  for ONLY_LOVE_TV in ${ADD_LOVE_TV_LIST[@]}
  do
      NEW_ADD_TV_INFO=$(grep -Eo "${ONLY_LOVE_TV}" ${NEW_SOURCE_FILE_NAME} |sort |uniq|awk -F "," '{print $2}')
      if [[ ! -z ${NEW_ADD_TV_INFO} ]];then
         echo "      新增节目 ${NEW_ADD_TV_INFO}"
      fi
      for GUOLV_HTTP_ADDRESS in $(grep -EA 1 "${ONLY_LOVE_TV}" ${NEW_SOURCE_FILE_NAME}|sed "/^--/d"|grep -E "^http")
      do
          if [[ $(grep ${GUOLV_HTTP_ADDRESS} ${NEWFILE_2}|wc -l) == 0 ]];then
              grep -B 1 "${GUOLV_HTTP_ADDRESS}" ${NEW_SOURCE_FILE_NAME}|sed "/^--/d" >> ${MYLOVETV_1}
          fi
      done
  done
  # 修改group-title为自定义的group-title
  sed -i "s/group-title=.*\,/group-title=\"${ADD_MY_ZIDINGYI_GROUP_TITLE}\"\,/g" ${MYLOVETV_1}
  # 将喜欢的节目加入到kl.txt中
  sed -i "${HANG_NUM_ADD_1}r ${MYLOVETV_1}" ${MY_SOURCE_FILE_NAME}
}


# ---------------------------------------------------------------------------------------------------
# 作用： 下载某个url对应的文件
# ---------------------------------------------------------------------------------------------------
# 【使用方法如下：
#           downLoadUrlFile "${下载文件url地址}"             \
#                           "${url对应的文件名字-可以自定义}" \
#                           "${尝试下载几次,失败后就报错不在尝试下载}"               \
#                           "${浏览器访问时候的UA(默认是浏览器，可以模拟TVBOX访问)}"  \
#                           "${防止下载文件时wget或者curl命令卡住设置的超时时间}"
# 】 
downLoadUrlFile(){
  DOWNLOAD_URL_ADD=$1
  DOWNLOAD_URL_FILENAME=$2
  TRY_DOWNLOAD_NUM=$3
  BROWSER_UA=$4
  DOWNLOAD_TIMEOUT=$5
  if [ -z "$DOWNLOAD_URL_ADD" ] || [ -z "$DOWNLOAD_URL_FILENAME" ] || [ -z "$TRY_DOWNLOAD_NUM" ] || [ -z "$BROWSER_UA" ] || [ -z "$DOWNLOAD_TIMEOUT" ]; then
          echo "downLoadUrlFile方法参数使用有误：请检查" && exit 4
  fi
  START_TRY_DOWNLOAD_NUM=0
  echo "START:开始下载${DOWNLOAD_URL_FILENAME}文件"
  while [ ${START_TRY_DOWNLOAD_NUM} -lt ${TRY_DOWNLOAD_NUM} ]
  do
          START_TRY_DOWNLOAD_NUM=$((START_TRY_DOWNLOAD_NUM + 1))
          echo "      第${START_TRY_DOWNLOAD_NUM}次下载: ${DOWNLOAD_URL_FILENAME}"
          # 下面wget和curl打开一种方法使用即可，两种都可以正常下载。切勿两个同时打开使用
          # === wget 方式下载文件
          if   [[ ${BROWSER_UA} == 'default_ua' ]];then
              # --tries=1 表示让 wget 只尝试下载 1 次，失败后不再重试.即下载时若遇到网络问题或服务器无响应，wget 不会自动重新连接，直接报错退出。
              # -q / --quiet：静默模式，完全不输出任何信息
              # --no-cache作用：禁止代理 / 服务器缓存**，自动带上请求头 `Cache-Control: no-cache, Pragma: no-cache`，强制拉取最新源文件
              timeout ${DOWNLOAD_TIMEOUT} wget -q --no-cache -O ${DOWNLOAD_URL_FILENAME} --tries=1 ${DOWNLOAD_URL_ADD}
          elif [[ ${BROWSER_UA} == 'tvbox_ua' ]];then
              # ua为tvbox_ux时会模拟tvbox客户端访问文件
              timeout ${DOWNLOAD_TIMEOUT} wget -U "okhttp/3.12.1" -q --no-cache -O ${DOWNLOAD_URL_FILENAME} --tries=1 ${DOWNLOAD_URL_ADD}
          fi    
          

          ## === curl 方式下载文件
          #if   [[ ${BROWSER_UA} == 'default_ua' ]];then
          #      # -s 静默输出
          #      # -m 单次请求最大等待 6 秒（超时自动判定失败）
          #      # -f 4xx、5xx 状态码都会直接让 curl 返回失败
          #      # -o /dev/null 把响应内容丢弃.本次需要内容，将内容放在了$file中
          #      timeout ${DOWNLOAD_TIMEOUT} curl -f -s -m 5 ${DOWNLOAD_URL_ADD} -o ${DOWNLOAD_URL_FILENAME}
          #elif  [[ ${BROWSER_UA} == 'tvbox_ua' ]];then
          #      # ua为tvbox_ux时会模拟tvbox客户端访问文件
          #      timeout ${DOWNLOAD_TIMEOUT} curl -A "okhttp/3.12.1" -f -s -m 5   ${DOWNLOAD_URL_ADD} -o ${DOWNLOAD_URL_FILENAME}
          #fi
          if [ $? -eq 0 ];then
                  echo "      END: 成功下载${DOWNLOAD_URL_FILENAME}文件"
                  break
          elif [[ ${START_TRY_DOWNLOAD_NUM} -eq ${TRY_DOWNLOAD_NUM} ]];then
                  echo "      ERROR: 下载${DOWNLOAD_URL_FILENAME}文件失败"
                  exit 4
          fi
          sleep 3
  done
}

# ---------------------------------------------------------------------------------------------------
# 作用：发现了新的其他好用源文件，处理下下文件将其追加到本地live.m3u文件内
# ---------------------------------------------------------------------------------------------------
add_new_source_to_live_m3u(){
  NEW_GOOD_SOURCE=( \
        # 海外wfxy（格式:"网站   下载本地文件名"）
        "https://5gtv.tmxk.kdns.fr/live.m3u?key=TMXK888   weifengxiaoyi-hw.txt"  \
        # 国内wfxy（格式:"网站   下载本地文件名"）
        "https://dotv.tmxk.kdns.fr/live.m3u?key=LEON888   weifengxiaoyi-gn.txt"  \
        # kl体育
        #"https://ty.jsnzkpg.de5.net/all.m3u   kl-tiyu.txt"  
  )
  while IFS=' ' read -r url file
  do
      downLoadUrlFile "${url}" "${file}" "20" "default_ua" '5' && dos2unix_file "${file}"
      NEW_FILE_NUM=$(grep -En "TG频道"  ${file}|awk -F ":" '{print $1}')
      if [[ ! -z ${NEW_FILE_NUM} ]];then
          sed -i -e "1d" -e "${NEW_FILE_NUM},`echo $((${NEW_FILE_NUM} + 1))`d" ${file}
          echo "处理${file}文件中数据，删除TG等无关信息"
      fi
      cat ${file} >> ${NEW_SOURCE_FILE_NAME}
  done < <(printf "%s\n" "${NEW_GOOD_SOURCE[@]}")
}

# ---------------------------------------------------------------------------------------------------
# 作用：下载需要的文件并处理(合并成我需要的样式)
# ---------------------------------------------------------------------------------------------------
local_chuli_yuan_source(){
  #NEW_DATE=$(date +%Y.%m.%d)
  #MY_SOURCE_ADD='https://gh-proxy.org/https://raw.githubusercontent.com/YONGHU01/myREPO/refs/heads/main/TV/test.txt'
  #NEW_SOURCE_ADD='https://live.152319.xyz/live.m3u'
  #MY_SOURCE_FILE_NAME=$( echo ${MY_SOURCE_ADD} |awk -F "/" '{print $NF}')
  #NEW_SOURCE_FILE_NAME=$(echo ${NEW_SOURCE_ADD}|awk -F "/" '{print $NF}')

  if [ -f ${MY_SOURCE_FILE_NAME} ];then
     rm -f ${MY_SOURCE_FILE_NAME}*
  fi
  if [ -f ${NEW_SOURCE_FILE_NAME} ];then
    rm -f ${NEW_SOURCE_FILE_NAME}*
  fi

  # 下载我得源文件和更新源文件
  downLoadUrlFile "${MY_SOURCE_ADD}" "${MY_SOURCE_FILE_NAME}" "20" "default_ua" '5' && dos2unix_file "${MY_SOURCE_FILE_NAME}"
  downLoadUrlFile "${NEW_SOURCE_ADD}" "${NEW_SOURCE_FILE_NAME}" "20" "tvbox_ua" '5' && dos2unix_file "${NEW_SOURCE_FILE_NAME}"
  # 查找文本中"#============="所在行数
  FIND_ME_FILE_ONE_NUM=$(grep -En "#=====+" ${MY_SOURCE_FILE_NAME} |head -1|awk -F ":" '{print $1}')
  FIND_ME_FILE_TWO_NUM=$(grep -En "#=====+" ${MY_SOURCE_FILE_NAME} |tail -1|awk -F ":" '{print $1}')
  # 将行数进行加减法，应用于删除旧数据,添加新数据
  ME_FILE_ONE_NUM=`echo $((${FIND_ME_FILE_ONE_NUM} + 1))`
  ME_FILE_TWO_NUM=`echo $((${FIND_ME_FILE_TWO_NUM} - 1))`

  # 删除${MY_SOURCE_FILE_NAME}旧数据
  echo "删除 ${MY_SOURCE_FILE_NAME}文件中的旧源数据"
  sed -i "${ME_FILE_ONE_NUM},${ME_FILE_TWO_NUM}d" ${MY_SOURCE_FILE_NAME}
  # ==================== 添加新发现的源到live.m3u文件中然后在进行同一处理
  add_new_source_to_live_m3u
  ## ==================== 处理${NEW_SOURCE_FILE_NAME}文件数据
  #NEW_FILE_NUM=$(grep -En  "TG频道" ${NEW_SOURCE_FILE_NAME}|grep "官网地址"|awk -F ":" '{print $1}')
  NEW_FILE_NUM=$(grep -En  "TG频道" ${NEW_SOURCE_FILE_NAME}|awk -F ":" '{print $1}')
  if [[ ! -z ${NEW_FILE_NUM} ]];then
      echo "处理${NEW_SOURCE_FILE_NAME}文件中数据，删除TG等无关信息"
      sed -i -e "1d" -e "${NEW_FILE_NUM},`echo $((${NEW_FILE_NUM} + 1))`d" ${NEW_SOURCE_FILE_NAME}
  fi
  # ====
  echo "添加处理后的${NEW_SOURCE_FILE_NAME}文件中源到${MY_SOURCE_FILE_NAME}文件中"
  sed -i "${FIND_ME_FILE_ONE_NUM}r ${NEW_SOURCE_FILE_NAME}" ${MY_SOURCE_FILE_NAME}
  echo "更新${MY_SOURCE_FILE_NAME}文件中时间信息"
  sed -i "s/更新时间.*/更新时间${NEW_DATE}/g" ${MY_SOURCE_FILE_NAME}
}

# ---------------------------------------------------------------------------------------------------
# 作用： 重新排序我自定义组中的YW节目顺序
# ---------------------------------------------------------------------------------------------------
sorting_yw(){
    # ==================== 重新排序自定义组中YW节目
    ys_sorting=( \
        CCTV1    \
        CCTV2    \
        CCTV3    \
        CCTV4    \
        CCTV5    \
        CCTV5+   \
        CCTV6    \
        CCTV7    \
        CCTV8    \
        CCTV9    \
        CCTV10   \
        CCTV11   \
        CCTV12   \
        CCTV13   \
        CCTV14   \
        CCTV15   \
        CCTV16   \
        CCTV17   \
    ) 
    ws_sorting=(     \
        北京卫视     \
        辽宁卫视     \
        天津卫视     \
        东方卫视     \
        湖南卫视     \
        吉林卫视     \
        浙江卫视     \
        山东卫视     \
        黑龙江卫视   \
        四川卫视     \
        河南卫视     \
        安徽卫视     \
        云南卫视     \
        贵州卫视     \
        海南卫视     \
        陕西卫视     \
        广东卫视     \
        河北卫视     \
        重庆卫视     \
        深圳卫视     \
        东南卫视     \
        甘肃卫视     \
        广西卫视     \
        湖北卫视     \
        江苏卫视     \
        江西卫视     \
        山西卫视     \
        宁夏卫视     \
        海峡卫视     \
        青海卫视     \
        兵团卫视     \
        大湾区卫视   \
        三沙卫视     \
        厦门卫视     \
        山东教育卫视  \
        西藏卫视     \
        新疆卫视    \
        内蒙古卫视   \        
        中国农林卫视 \
    )
    echo "检查自定义组中是否有多出来的央卫视台...."
    YS_IF_MORE=$(grep -Ei  ",.*cctv"  ${NEWFILE_2}|awk -F "," '{print $NF"," }'|sort|uniq)
    for ys in ${ys_sorting[@]}
    do
            YS_IF_MORE=$(echo ${YS_IF_MORE}|sed "s/${ys},//g")
    done
    if  [[ ! -z $YS_IF_MORE ]];then
            echo "      本次检查出来自定义组重排序YS中缺失 【 ${YS_IF_MORE} 】节目，如需要新增频道请在ys_sorting中添加."
    else
            echo "      本次检查暂无缺失YS新增频道"        
    fi
    WS_IF_MORE=$(grep -Ei  ",.*卫视"  ${NEWFILE_2}|awk -F "," '{print $NF","}'|sort|uniq)
    for ws in ${ws_sorting[@]}
    do
            WS_IF_MORE=$(echo ${WS_IF_MORE}|sed "s/${ws},//g")
    done
    if  [[ ! -z $WS_IF_MORE ]];then
            echo "      本次检查出来自定义组重排序WS中缺失 【 ${WS_IF_MORE} 】节目，如需要新增频道请在ws_sorting中添加."
    else
            echo "      本次检查暂无缺失WS新增频道"
    fi
    echo '检查自定义组中是否有多出来的央卫视台 - END ....'
    TMPDIR_YS=tmp_ys
    TMPDIR_WS=tmp_ws
    echo '' >${TMPDIR_YS}
    echo '' >${TMPDIR_WS}
    for  ys in ${ys_sorting[@]}
    do
        if [ ! -z ${ys} ];then
            grep -Ei  ",.*cctv" -A1 ${NEWFILE_2}|sed "/^--/d"|grep -i ",${ys}$" -A1|sed "/^--/d" >>${TMPDIR_YS}
        fi
    done
    for  ws in ${ws_sorting[@]}
    do
        if [ ! -z ${ws} ];then
            grep -Ei  ",.*卫视" -A1 ${NEWFILE_2}|sed "/^--/d"|grep -i ",${ws}$" -A1|sed "/^--/d" >>${TMPDIR_WS}
        fi
    done
    cat ${TMPDIR_YS} > ${NEWFILE_2}
    cat ${TMPDIR_WS} >> ${NEWFILE_2}
    
}

# ---------------------------------------------------------------------------------------------------
# 作用：单独添加一个我需要的group_title
# ---------------------------------------------------------------------------------------------------
custom_yangweishi(){
  ADD_MY_ZIDINGYI_GROUP_TITLE=$1
  if [[ -z $ADD_MY_ZIDINGYI_GROUP_TITLE ]];then
    echo '缺失自定组名参数，用法错误' && exit 4
  fi
  # 确保两个文件为空
  if [ -f ${NEWFILE_1} ];then
     rm -f ${NEWFILE_1}*
  fi
  if [ -f ${NEWFILE_2} ];then
    rm -f ${NEWFILE_2}*
  fi
  # 获取全部ys/ws的group-title并且去重
  GET_ALL_YANGWEISHI_GROUPTITLE=$(grep -Ei "cctv1|北京卫视|东方卫视|辽宁卫视" ${NEW_SOURCE_FILE_NAME} |\
                                grep -E -o "group-title=.*,"|sed 's/,//g'|sort|uniq|grep -Ev "体育|内网|ITV"|sort -r)
  echo "本次整合group-title全部节目到我自定义group-title中，整合group-title列表信息如下："
  # // 处理文件：根据上面GET_ALL_YANGWEISHI_GROUPTITLE进行遍历获取需要的ys/ws到NEWFILE_1文件
  for group_title in ${GET_ALL_YANGWEISHI_GROUPTITLE[@]}
  do
    echo "      整合 ${group_title}"
    GET_GROUP_TATLE_VALUE=$(echo ${group_title}|awk -F "\"" '{print $2}')
    grep -A 1 -F -- ${GET_GROUP_TATLE_VALUE}  ${NEW_SOURCE_FILE_NAME} >>${NEWFILE_1}
  done

  # // 处理文件：将NEWFILE_1文件中的ys/ws先放在NEWFILE_2文件中
  grep -Ei  ",.*cctv" -A 1 ${NEWFILE_1}|sed "/^--/d" >> ${NEWFILE_2}
  grep -Ei  ",.*卫视" -A 1 ${NEWFILE_1}|sed "/^--/d" >> ${NEWFILE_2}
  # 将cctv-1这种格式全部转换为cctv1的格式("///I"不区分大小写)
  sed  -i "s/,cctv-/,cctv/Ig"  ${NEWFILE_2}
  # 将(,.*卫视HD)/(,.*卫视后面有其他字符)的这种格式全部转换为(,.*卫视)的格式
  #     (.*卫视) 捕获到 卫视 为止
  #     ().* 匹配卫视后面所有字符，直接替换成捕获组 '\1'
  #     () 就是捕获组：把括号里匹配到的内容存起来，后面用 `\1` 调取。
  #        '\1' = 第 1 个'()' 捕获到的内容
  #        '\2' = 第 2 个'()'，以此类推
  sed -i -E 's/(group-title=".*",.*卫视).*/\1/'   ${NEWFILE_2}
  # ============================================================== 在NEWFILE_2文件中转换所有带中文的ys名字为统一的ys名 - START
  # ==============================================================
  # ==============================================================
  # 获取NEWFILE_2中所有ys的名字
  GET_CCTV_CHINESE=$(awk -F "," '{print $NF}' ${NEWFILE_2} |grep -Ev "^http"|grep -Ei "cctv(1[0-7]|[1-9])"|grep -Ev "欧|美"|sort|uniq)
  #for ONLY_CCTV_CHINESE in ${GET_CCTV_CHINESE[@]}
  while read line
  do
    # 将ys的英文名字全部变为大写字母
    #UP_CCTV_CHINESE=$(echo ${ONLY_CCTV_CHINESE}|grep -Eio "[a-z]+[0-9]{1,2}|[a-z]+[0-9]{1,2}\+"|tr '[:lower:]' '[:upper:]')
    #sed -i  "s/,${ONLY_CCTV_CHINESE}/,${UP_CCTV_CHINESE}/g" ${NEWFILE_2}
    UP_CCTV_CHINESE=$(echo ${line}|sed -E 's/cctv/CCTV/Ig; s/ //g ; s/2K//Ig; s/4K//Ig; s/8K//Ig')
    for cctv_num in {17..1}
    do
       # 判断echo ${line}是否包含CCTV{17..1},倒序查不会查重复将cctv17误grep成cctv1
       if [[  $(echo ${UP_CCTV_CHINESE}|grep "CCTV${cctv_num}") ]];then
          # 单独判断cctv5，因为有cctv5+。
          if [[ ${cctv_num} == 5 ]];then
               if [[ $(echo ${UP_CCTV_CHINESE}|grep 'CCTV5+') ]];then
                    sed -i  "s/,${line}$/,CCTV5+/g" ${NEWFILE_2}
                    break
               elif [[ $(echo ${UP_CCTV_CHINESE}|grep 'CCTV5') ]];then
                    sed -i  "s/,${line}$/,CCTV5/g" ${NEWFILE_2}
                    break
               fi
          else
               sed -i  "s/,${line}$/,CCTV${cctv_num}/g" ${NEWFILE_2}
               break
          fi
       fi
    done
  done <<< ${GET_CCTV_CHINESE}
  # ==============================================================
  # ==============================================================
  # ============================================================== 在NEWFILE_2文件中转换所有带中文的ys名字为统一的ys名 - END
  # 修改/group-title为自定义的group-title
  sed -i "s/group-title=.*\,/group-title=\"${ADD_MY_ZIDINGYI_GROUP_TITLE}\"\,/g" ${NEWFILE_2}
  \cp -rp ${NEWFILE_2} ${NEWFILE_2}.bak
  # ====================  有的软件用tvg-name参数显示频道名称,不适用后面的",CCTV13"显示
  # 将",CCTV13"和tvg-name中的名称统一
  echo "处理${NEWFILE_2}文件tvg-name对应值与显示名称不统一问题。。。"
  SED_CHANGE_TVG_NAME_INFO=""
  while read info 
  do
          if [[ $(echo $info|grep 'tvg-name') ]];then
             TVG_NAME_INFO=$( echo $info|awk -F "tvg-name=" '{print $2}'|awk '{print "tvg-name="$1}')
             TVG_NAME_VALUE=$(echo $info|awk -F "tvg-name=" '{print $2}'|awk '{print $1}')
             DISPLAY_NAME=$(echo $info|awk -F "," '{print $NF}')
             if [[ ! $(echo ${TVG_NAME_VALUE}|grep -w ${DISPLAY_NAME}) ]];then
                LINE_NUM=$(echo $info|awk -F ":" '{print $1}')
                #echo $LINE_NUM
                #echo $info && sleep 1
                SED_CHANGE_TVG_NAME_INFO+=" -e ${LINE_NUM}s/${TVG_NAME_INFO}/tvg-name=\"${DISPLAY_NAME}\"/"
                echo "      处理${NEWFILE_2}文件：${LINE_NUM}行【${TVG_NAME_INFO}】 为 【tvg-name=\"${DISPLAY_NAME}\"】"
             fi
          fi
          #echo $SED_CHANGE_TVG_NAME_INFO
  done < <(grep -Evn "^http|^[[:space:]]*$" ${NEWFILE_2})
  sed  -i ${SED_CHANGE_TVG_NAME_INFO} ${NEWFILE_2}
  # ==================== 重新排序自定义组中央卫节目
  sorting_yw
  # ====================
  # ====================
  # // 添加处理好的文件到kl文本中的第一行
  # 查找文本中"#============="所在行数
  FIND_ME_FILE_ONE_NUM=$(grep -En "#=====+" ${MY_SOURCE_FILE_NAME} |head -1|awk -F ":" '{print $1}')
  # ====
  echo "添加新group-title的源到${MY_SOURCE_FILE_NAME}文件中..."
  sed -i "${FIND_ME_FILE_ONE_NUM}r ${NEWFILE_2}" ${MY_SOURCE_FILE_NAME}
}

# ---------------------------------------------------------------------------------------------------
# 作用：上传本次修改好的文件
# ---------------------------------------------------------------------------------------------------
upload_migu_to_github(){
  set -e
  # ====== 配置区 ======
  #USER_NAME='YONGHU01'
  # 仓库名
  #REPO_NAME='myREPO'
  #LOCAL_UPLOAD_FILE_NAME="test.txt"
  LOCAL_UPLOAD_FILE_NAME="${MY_SOURCE_FILE_NAME}"
  #LOCAL_UPLOAD_FILE_ADD="${LOCAL_SOURCE_FILE_DIR}/test.txt"
  LOCAL_UPLOAD_FILE_ADD="${LOCAL_SOURCE_FILE_DIR}/${MY_SOURCE_FILE_NAME}"
  #BRANCH="main"
  #LOCAL_REPO_DIR="${GITHUB_SOURCE_FILE_DIR}"
  TV_DIR=${LOCAL_REPO_DIR}/TV
  # 仓库地址
  REPO_URL="https://github.com/${USER_NAME}/${REPO_NAME}.git"
  ## ======= 使用公钥连接github地址
  ## 本地生成ssh-key，执行ssh-keygen命令
  ## github设置公钥模式允许本地机器访问
  ##    公钥上传地址https://github.com/settings/keys
  ##    点击New SSH keys 填入本地/root/.ssh/id_rsa.pub中内容,名称任意填写直接add
  ##    添加完成后再本地机器上测试,执行命令：ssh -T git@github.com
  REMOTE_ADD="git@github.com:${USER_NAME}/${REPO_NAME}.git"
  # ====================
  echo "1. 检查源文件..."
  if [ ! -f "$LOCAL_UPLOAD_FILE_ADD" ]; then
    echo "文件不存在: $LOCAL_UPLOAD_FILE_ADD"
    exit 1
  fi

  echo "2. 初始化或更新仓库..."

  if [ ! -d "$LOCAL_REPO_DIR/.git" ]; then
    rm -rf "${LOCAL_REPO_DIR}/*"
    git clone "$REPO_URL" "$LOCAL_REPO_DIR"
  else
    cd "$LOCAL_REPO_DIR"
    git fetch origin
    git reset --hard origin/$BRANCH
  fi
  cd "$LOCAL_REPO_DIR"
  echo "3. 覆盖文件..."
  \cp -f "$LOCAL_UPLOAD_FILE_ADD" "$TV_DIR/$LOCAL_UPLOAD_FILE_NAME"

  echo "4. 提交变更..."
  git add "${TV_DIR}/${LOCAL_UPLOAD_FILE_NAME}"

  # 判断是否有变化（避免空提交报错）
  if git diff --cached --quiet; then
    echo "无变化，跳过提交"
    exit 0
  fi

  git commit -m "update mg.txt $(date '+%F %T')"

  echo "5. 推送到GitHub（覆盖远端）..."
  git remote set-url origin ${REMOTE_ADD}
  git push origin $BRANCH
  if [[ $? -ne 0 ]]; then echo '❌ 代码上传github失败！';exit 4; fi
  echo "完成上传"
}

# ---------------------------------------------------------------------------------------------------
# 作用：全局变量
# ---------------------------------------------------------------------------------------------------
env_load (){
  NEW_DATE=$(date +%Y.%m.%d)
  SIM_DATE=$(date +%m.%d)
  # 下载源文件到本地处理的目录
  FILE_DIR_ADD=$(cd $(dirname "$0") ; pwd)
  LOCAL_SOURCE_FILE_DIR=${FILE_DIR_ADD}/localSource
  #LOCAL_SOURCE_FILE_DIR=/tmp/localSource
  NEWFILE_1="${LOCAL_SOURCE_FILE_DIR}/tvall.1.m3u"
  NEWFILE_2="${LOCAL_SOURCE_FILE_DIR}/tvall.2.m3u"
  # 我喜欢的节目过滤出来后存放的目录
  MYLOVETV_1="${LOCAL_SOURCE_FILE_DIR}/mylove.1.m3u"
  # github下载项目目录地址
  #GITHUB_SOURCE_FILE_DIR=/tmp/githubSource
  GITHUB_SOURCE_FILE_DIR=${FILE_DIR_ADD}/githubSource
  # 我的源，下载到本地后进行处理内容
  MY_SOURCE_ADD='https://gh-proxy.com/https://raw.githubusercontent.com/1faith1/myKstore/refs/heads/main/TV/kl.txt'
  # 截断文件名（test.txt）
  MY_SOURCE_FILE_NAME=$( echo ${MY_SOURCE_ADD} |awk -F "/" '{print $NF}')
  # 官方源，下载到本地后处理内容
  NEW_SOURCE_ADD='https://iptv.445569.xyz/live.m3u'
  # 截断文件名（live.m3u）
  #NEW_SOURCE_FILE_NAME=$(echo ${NEW_SOURCE_ADD}|awk -F "/" '{print $NF}')
  NEW_SOURCE_FILE_NAME='live.m3u'
  # github用户名
  USER_NAME='1faith1'
  # 仓库名
  REPO_NAME='myKstore'
  # 分支名
  BRANCH="main"
  LOCAL_REPO_DIR="${GITHUB_SOURCE_FILE_DIR}"
  TV_DIR=${LOCAL_REPO_DIR}/TV
  # 我自定义的新加组名称
  ADD_MY_ZIDINGYI_GROUP_TITLE_1="🔥TV汇总-${SIM_DATE}"
}

# ---------------------------------------------------------------------------------------------------
# 主函数
# ---------------------------------------------------------------------------------------------------
main (){
  env_load
  mkdir -p ${LOCAL_SOURCE_FILE_DIR}
  mkdir -p ${GITHUB_SOURCE_FILE_DIR}
  
  cd ${LOCAL_SOURCE_FILE_DIR}
  local_chuli_yuan_source
  remove_group_title
  custom_yangweishi     ${ADD_MY_ZIDINGYI_GROUP_TITLE_1}
  #del_tv_to_group_title ${ADD_MY_ZIDINGYI_GROUP_TITLE_1}
  add_tv_to_group_title ${ADD_MY_ZIDINGYI_GROUP_TITLE_1}
  
  # ==================== 清理"某个文件" 中 "某个组"下失效的url
  echo "清理${MY_SOURCE_FILE_NAME}文件${ADD_MY_ZIDINGYI_GROUP_TITLE_1}组中失效的url，过程较长请耐心等待。。。。。。"
  \cp -rp ${MY_SOURCE_FILE_NAME} ${MY_SOURCE_FILE_NAME}.del_failure.bak
   del_failure_url "${MY_SOURCE_FILE_NAME}" "${ADD_MY_ZIDINGYI_GROUP_TITLE_1}"
  # ==================== 清理文件中失效的url END
  
  cd ${GITHUB_SOURCE_FILE_DIR}
  upload_migu_to_github
}
# ====================================================================================================
main

