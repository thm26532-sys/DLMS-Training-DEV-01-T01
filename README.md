# DLMS-Training-DEV-01-T01
## شرح القيود الثلاثة
1. **المفتاح الأساسي (`PRIMARY KEY`):** يضمن تعريف كل سجل بشكل فريد ولا يقبل القيمة الفارغة (`NULL`)، مثل `technician_id` في `Technicians` و`work_order_id` في `WorkOrders`.
2. **قيد التفرد (`UNIQUE`):** يمنع تكرار القيمة في عمود معين داخل الجدول، مثل `reference_number` حتى لا يتكرر رقم أمر العمل (مثل `WO-DLMS-101`).
3. **المفتاح الخارجي (`FOREIGN KEY`):** يربط `WorkOrders.technician_id` بـ `Technicians.technician_id` ليمنع ربط أمر عمل برقم فني غير موجود (مثل `999`).
