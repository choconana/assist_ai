#!/bin/bash
echo "停止 Neo4j 服务..."
docker exec -it local_neo4j neo4j stop

echo "开始导入数据..."
docker exec -it local_neo4j neo4j-admin database import full neo4j --overwrite-destination \
  --nodes=Product=/home/product_nodes.csv \
  --nodes=Category=/home/category_nodes.csv \
  --nodes=Supplier=/home/supplier_nodes.csv \
  --nodes=Customer=/home/customer_nodes.csv \
  --nodes=Employee=/home/employee_nodes.csv \
  --nodes=Shipper=/home/shipper_nodes.csv \
  --nodes=Order=/home/order_nodes.csv \
  --nodes=Review=/home/review_nodes.csv \
  --relationships=BELONGS_TO=/home/product_category_edges.csv \
  --relationships=SUPPLIED_BY=/home/product_supplier_edges.csv \
  --relationships=PLACED=/home/customer_order_edges.csv \
  --relationships=PROCESSED=/home/employee_order_edges.csv \
  --relationships=SHIPPED_VIA=/home/order_shipper_edges.csv \
  --relationships=CONTAINS=/home/order_product_edges.csv \
  --relationships=REPORTS_TO=/home/employee_reports_to_edges.csv \
  --relationships=WROTE=/home/customer_review_edges.csv \
  --relationships=ABOUT=/home/review_product_edges.csv \
  --delimiter="," \
  --array-delimiter=";" \
  --skip-bad-relationships=true \
  --skip-duplicate-nodes=true

echo "重新启动 Neo4j 服务..."
docker exec -it local_neo4j neo4j start

echo "导入完成！"