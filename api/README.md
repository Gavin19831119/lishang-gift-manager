# 礼尚 API 接口设计

版本：v1.0 | 更新：2026-04-27

## 认证

| 方法 | 端点 | 描述 |
|------|------|------|
| POST | /auth/wechat-login | 微信静默登录，获取 session |

## 用户

| 方法 | 端点 | 描述 |
|------|------|------|
| GET | /users/me | 获取个人资料 |
| PATCH | /users/me | 更新个人资料 |

## 关系管理

| 方法 | 端点 | 描述 |
|------|------|------|
| GET | /relations | 列出所有关系（支持分页、排序） |
| POST | /relations | 新建关系 |
| GET | /relations/:id | 关系详情（含礼物墙） |
| PATCH | /relations/:id | 更新关系 |
| DELETE | /relations/:id | 删除关系 |
| GET | /relations/:id/intimacy | 获取亲密度评分及详情 |

## 礼物档案

| 方法 | 端点 | 描述 |
|------|------|------|
| GET | /gifts | 列出礼物（支持过滤：relation_id, giver_type, date_range） |
| POST | /gifts | 录入礼物 |
| GET | /gifts/:id | 礼物详情 |
| DELETE | /gifts/:id | 删除礼物 |
| GET | /relations/:id/gift-wall | 收礼人礼物墙 |

## AI 推荐

| 方法 | 端点 | 描述 |
|------|------|------|
| POST | /ai/recommend | 送礼推荐 |
| POST | /ai/analyze-relation | 关系分析 |

### 推荐请求示例

```json
POST /ai/recommend
{
  "target_relation_id": "uuid",
  "occasion": "birthday",
  "budget_range": "200-500"
}
