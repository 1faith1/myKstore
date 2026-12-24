// ======= 用户配置区 START =======
const NEW_RULES = [
  "DOMAIN-SUFFIX,bing.com,DIRECT",
  "DOMAIN-SUFFIX,csdn.net,DIRECT",
  "DOMAIN-SUFFIX,xdgame.com,DIRECT",
  "DOMAIN-SUFFIX,steamstatic.com,DIRECT",
  "DOMAIN-SUFFIX,store.cdn.queniuqe.com,DIRECT",
  "DOMAIN-SUFFIX,steamserver.net,DIRECT",
  "DOMAIN-SUFFIX,www.sina.com.cn,DIRECT",
  "IP-CIDR,154.44.20.0/24,DIRECT",
  "IP-CIDR,64.90.2.90/24,DIRECT",  // 闪链地址 - https://mf.dp.wpurl.cc/user/parse 
];

const FIXED_OR_CUSTOM = {
  FIXED_TEST_URL: "http://www.gstatic.com/generate_204",
  FIXED_INTERVAL: 300, // 5分钟测速一次
  FIXED_TOLERANCE: 50,

};
const TYPE_PROXY_CONFIG =[
  FIXED_TYPE_URL_TEST: "url: FIXED_OR_CUSTOM.FIXED_TEST_URL, interval: FIXED_OR_CUSTOM.FIXED_INTERVAL, tolerance: FIXED_OR_CUSTOM.FIXED_TOLERANCE",
  CUSTOM_TYPE_URL_TEST: "url: FIXED_OR_CUSTOM.FIXED_TEST_URL, interval: FIXED_OR_CUSTOM.FIXED_INTERVAL, tolerance: FIXED_OR_CUSTOM.FIXED_TOLERANCE",
]
const URLTEST_PROXY_CONFIG = [
  { region: "全部",      },
  { region: "香港",     url: "FIXED_OR_CUSTOM.FIXED_TEST_URL", interval: FIXED_OR_CUSTOM.FIXED_INTERVAL, tolerance: FIXED_OR_CUSTOM.FIXED_TOLERANCE },
  { region: "台湾",     url: "FIXED_OR_CUSTOM.FIXED_TEST_URL", interval: FIXED_OR_CUSTOM.FIXED_INTERVAL, tolerance: FIXED_OR_CUSTOM.FIXED_TOLERANCE },
  { region: "新加坡",   url: "FIXED_OR_CUSTOM.FIXED_TEST_URL", interval: FIXED_OR_CUSTOM.FIXED_INTERVAL, tolerance: FIXED_OR_CUSTOM.FIXED_TOLERANCE },
  { region: "加拿大",   url: "FIXED_OR_CUSTOM.FIXED_TEST_URL", interval: FIXED_OR_CUSTOM.FIXED_INTERVAL, tolerance: FIXED_OR_CUSTOM.FIXED_TOLERANCE },
  { region: "美国",     url: "FIXED_OR_CUSTOM.FIXED_TEST_URL", interval: FIXED_OR_CUSTOM.FIXED_INTERVAL, tolerance: FIXED_OR_CUSTOM.FIXED_TOLERANCE },
  { region: "日本",     url: "FIXED_OR_CUSTOM.FIXED_TEST_URL", interval: FIXED_OR_CUSTOM.FIXED_INTERVAL, tolerance: FIXED_OR_CUSTOM.FIXED_TOLERANCE },
  { region: "泰国",     url: "FIXED_OR_CUSTOM.FIXED_TEST_URL", interval: FIXED_OR_CUSTOM.FIXED_INTERVAL, tolerance: FIXED_OR_CUSTOM.FIXED_TOLERANCE },
  { region: "越南",     url: "FIXED_OR_CUSTOM.FIXED_TEST_URL", interval: FIXED_OR_CUSTOM.FIXED_INTERVAL, tolerance: FIXED_OR_CUSTOM.FIXED_TOLERANCE },
  { region: "德国",     url: "FIXED_OR_CUSTOM.FIXED_TEST_URL", interval: FIXED_OR_CUSTOM.FIXED_INTERVAL, tolerance: FIXED_OR_CUSTOM.FIXED_TOLERANCE },
  { region: "马来西亚", url: "FIXED_OR_CUSTOM.FIXED_TEST_URL", interval: FIXED_OR_CUSTOM.FIXED_INTERVAL, tolerance: FIXED_OR_CUSTOM.FIXED_TOLERANCE },
  { region: "巴西",     url: "FIXED_OR_CUSTOM.FIXED_TEST_URL", interval: FIXED_OR_CUSTOM.FIXED_INTERVAL, tolerance: FIXED_OR_CUSTOM.FIXED_TOLERANCE },
  { region: "科威特",   url: "FIXED_OR_CUSTOM.FIXED_TEST_URL", interval: FIXED_OR_CUSTOM.FIXED_INTERVAL, tolerance: FIXED_OR_CUSTOM.FIXED_TOLERANCE },
];

const PROXY_GROUPS = [];
for (const { region, url, interval, tolerance } of URLTEST_PROXY_CONFIG) {
  PROXY_GROUPS.push({
    name: `AAA - [${region}-自动更新]`,
    match: region === "全部" ? /.*/ : new RegExp(`(${region})`),
    interval,
    type: "url-test",
    url,
    tolerance,
  });
}
// ======= 用户配置区 END =======


// ============== 核心逻辑 ==============
const main = (config) => {
  console.log("🚀 FIClash 脚本开始执行");

  // 确保关键字段存在
  config.proxies ??= [];
  config["proxy-groups"] ??= [];
  config.rules ??= [];

  const allProxyNames = config.proxies.map(p => p.name);
  const groups = config["proxy-groups"];

  // ============ 处理规则 ============
  const rules = config.rules;
  const upperRules = rules.map(r => r.toUpperCase().trim());

  // // 插入点：第一个 MATCH / FINAL(会在最后面添加，如果默认规则中涵盖新添加的规则会不生效)
  // let insertIndex = rules.findIndex(r => {
  //   const u = r.toUpperCase();
  //   return u.startsWith("MATCH") || u.startsWith("FINAL");
  // });
  // if (insertIndex === -1) insertIndex = rules.length;
  
  // 插入点：在rules:下的第一行进行插入
  let insertIndex = 0

  let addedCount = 0;
  for (const rule of NEW_RULES) {
    const upper = rule.toUpperCase().trim();
    if (!upperRules.includes(upper)) {
      rules.splice(insertIndex, 0, rule);
      insertIndex++;
      addedCount++;
    }
  }

  if (addedCount > 0) {
    console.log(`✅ 添加规则 ${addedCount} 条`);
  } else {
    console.log("⚠️ 无需添加规则（均已存在）");
  }
  // ============ 处理自定义分组 ============
  // ========== 自动获取proxy-groups第一个分组 ==========
  const firstGroup = groups[0];
  // 兜底，防止第一个分组没有proxies数组
  if (firstGroup && !Array.isArray(firstGroup.proxies)) {
    firstGroup.proxies = [];
  }

  // 存放本次新创建的分组名称
  const newGroupNames = [];

  // 循环创建自定义分组
  for (const groupDef of PROXY_GROUPS) {
    let proxies = [];
    
    if (groupDef.proxies && Array.isArray(groupDef.proxies)) {
      proxies = groupDef.proxies;
    } else if (groupDef.match instanceof RegExp) {
      proxies = allProxyNames.filter(name => groupDef.match.test(name));
    }
    
    if (proxies.length === 0) {
      console.log(`⚠️ 代理组 [${groupDef.name}] 未匹配到任何节点`);
      continue;
    }
    // 组装分组基础结构
    let newName = `${groupDef.name} - [${proxies.length}节点]`;
    const newGroup = {
      name: newName,
      type: groupDef.type || "select",
      proxies,
    };
    // url-test / fallback 附加 interval、url、tolerance
    if (["url-test", "fallback"].includes(newGroup.type)) {
      if (typeof groupDef.interval === "number") {
        newGroup.interval = groupDef.interval;
      }
      if (typeof groupDef.url === "string") {
        newGroup.url = groupDef.url;
      }
      if (typeof groupDef.tolerance === "number") {
        newGroup.tolerance = groupDef.tolerance;
      }
    }
    // 去重新建分组
    const exists = groups.some(g => g.name === newGroup.name);
    if (!exists) {
      groups.push(newGroup);
      newGroupNames.push(newName);
      console.log(`✅ 添加代理组：${newName}（${proxies.length} 节点）type:${newGroup.type}`);
    } else {
      console.log(`⚠️ 已存在代理组：${newName}`);
    }
  }
  // 将本次新建分组名追加到【第一个分组】内部proxies，自动去重
  if (firstGroup && newGroupNames.length > 0) {
    for (const gName of newGroupNames) {
      if (!firstGroup.proxies.includes(gName)) {
        firstGroup.proxies.push(gName);
      }
    }
    console.log(`✅ 已将新增分组添加至proxy-groups第一个分组列表末尾`);
  } else if (!firstGroup) {
    console.log("⚠️ proxy-groups 暂无任何分组，跳过追加操作");
  }
  // ============ END ============
  console.log("🎉 FIClash 配置更新完成");
  return config;
};
