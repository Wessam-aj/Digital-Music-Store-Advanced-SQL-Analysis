# 🎵 Digital Music Store: Advanced SQL Business Analysis
![Database Schema](Chinook_Schema.png)
**[🔗 Click Here to View the SQL Queries Repository](Music_Store_Advanced_Queries.sql)**

## 🎯 Project Objective
To conduct a comprehensive business analysis for a global digital music retailer using Advanced SQL (Google BigQuery). The project aims to unravel a highly relational database (Chinook) to extract actionable insights regarding product profitability, global customer behavior, employee sales performance, and monthly revenue growth tracking.

## 🧠 Methodology & SQL Techniques
- **Database Architecture:** Navigated a complex schema of 11 interrelated tables using Multi-level `INNER JOIN` operations.
- **Window Functions:** Utilized `ROW_NUMBER() OVER(PARTITION BY ...)` to isolate the top-spending customer in each country.
- **Time-Series Analysis:** Applied the `LAG()` function to calculate month-over-month (MoM) revenue growth and contraction.
- **Common Table Expressions (CTEs):** Built modular queries (multiple `WITH` clauses) coupled with `CROSS JOIN` to calculate individual employee sales as a percentage of total corporate revenue.

## 📊 Key Findings
1. **The Product Champion:** "Rock" music is the undisputed market leader, generating exponentially higher sales volume and revenue compared to the runner-ups (Latin, Metal, and Alternative & Punk).
2. **Global VIPs Identified:** Successfully extracted the contact details and total spend of the absolute #1 customer in every operating country.
3. **Sales Force Bottleneck:** The entire global customer base is managed by only 3 Sales Support Agents. The top performer (Employee ID 3 - Jane) single-handedly accounted for **35.8%** of total company revenue.
4. **Revenue Volatility:** Time-series analysis revealed extreme month-over-month sales fluctuations. The company lacks a steady growth trajectory, relying instead on erratic, unpredictable sales spikes.

## 💡 Strategic Recommendations
* **Margin Optimization (Pricing Strategy):** Capitalize on the inelastic demand for "Rock" music by slightly increasing prices for top albums to maximize profit margins. Concurrently, launch targeted promotional campaigns for high-potential runner-up genres (Latin, Metal) to diversify the revenue stream.
* **VIP Customer Retention:** Launch a localized "VIP Appreciation" campaign targeting the #1 customer in each country with exclusive gifts or discounts. Consider a global "Customer of the Year" competition to gamify spending and increase Customer Lifetime Value (CLV).
* **Scale the Sales Force:** The current sales team is severely understaffed. Management must immediately hire additional Sales Agents to capture unexploited market share, while introducing a tiered commission structure to reward top performers like Jane and incentivize the rest of the team.
* **Stabilize Cash Flow:** The erratic monthly revenue indicates a transactional business model rather than a relational one. The company must urgently pivot toward long-term retention strategies (e.g., Subscription models or Loyalty programs) to ensure predictable, steady Monthly Recurring Revenue (MRR).

---

# 🎵 متجر الموسيقى الرقمي: تحليل الأعمال المتقدم باستخدام SQL

## 🎯 هدف المشروع
إجراء تحليل تجاري شامل لمتجر موسيقى رقمي عالمي باستخدام SQL المتقدم (Google BigQuery). يهدف المشروع إلى تفكيك قاعدة بيانات علائقية معقدة لاستخراج رؤى حول ربحية المنتجات، سلوك العملاء العالمي، تقييم أداء الموظفين، وحساب نسب النمو الشهري للمبيعات.

## 🧠 المنهجية وتقنيات SQL
- **هيكلة البيانات:** دمج جداول متعددة ومعقدة باستخدام `INNER JOIN` متعدد المستويات.
- **دوال النافذة (Window Functions):** استخدام `ROW_NUMBER()` لترتيب واستخراج العميل الأعلى إنفاقاً في كل دولة.
- **التحليل الزمني:** تطبيق دالة `LAG()` لحساب نسبة النمو والانكماش الشهري للمبيعات مقارنة بالشهر السابق.
- **الجداول المؤقتة (CTEs):** بناء استعلامات مركبة (باستخدام `WITH` و `CROSS JOIN`) لحساب النسبة المئوية لمبيعات كل موظف من إجمالي إيرادات الشركة.

## 📊 أبرز الاكتشافات
1. **المنتج البطل:** موسيقى "Rock" تتصدر المبيعات والإيرادات بفارق شاسع جداً عن باقي الأنواع (Latin, Metal, Alternative & Punk).
2. **نخبة العملاء:** تم بنجاح استخراج بيانات التواصل للعميل رقم 1 (الأكثر إنفاقاً) في كل دولة تعمل بها الشركة.
3. **أزمة فريق المبيعات:** 3 موظفين فقط يديرون المبيعات العالمية للشركة! وتتصدر الموظفة (جين) المبيعات باستحواذها على **35.8%** من إجمالي إيرادات الشركة.
4. **تذبذب الإيرادات:** أظهر التحليل الزمني عشوائية وتذبذباً حاداً في المبيعات الشهرية، مما يثبت غياب مسار نمو واضح ومستقر للشركة.

## 💡 التوصيات الاستراتيجية
* **تحسين هوامش الربح:** زيادة أسعار ألبومات الـ "Rock" نظراً للطلب العالي عليها لتعظيم الأرباح، مع إطلاق حملات تسويقية للأنواع الأخرى (Latin, Metal) لتنويع مصادر الدخل.
* **برنامج ولاء النخبة:** إرسال رسائل شكر وهدايا أو خصومات حصرية لأفضل عميل في كل دولة، مع إمكانية إطلاق مسابقة عالمية لأكثر العملاء ولاءً لتحفيز الاستهلاك.
* **توسيع فريق المبيعات:** تعيين موظفي مبيعات جدد لتغطية السوق العالمي، وتقديم حوافز ومكافآت مجزية لأفضل الموظفين (مثل جين) لرفع الإنتاجية.
* **استقرار التدفق النقدي:** بناءً على التذبذب الشهري، نوصي بشدة بتبني استراتيجيات تسويق طويلة الأمد (مثل برامج الاشتراك أو الولاء) لضمان تدفق إيرادات مستقر وزيادة الحصة السوقية.
