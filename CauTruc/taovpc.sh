>> # 10. Display results
>> 
>> echo "================================="
>> echo "Infrastructure created successfully"
>> echo "Region: $REGION"
>> echo "VPC: $VPC_ID"
>> echo "Subnet A: $SUBNET_A"
>> echo "Subnet B: $SUBNET_B"
>> echo "Internet Gateway: $IGW_ID"
>> echo "Route Table: $RT_ID"
>> echo "================================="
>> 
At line:27 char:3
+ if [ "$EXISTING_VPC" != "None" ]; then
+   ~
Missing '(' after 'if' in if statement.
At line:27 char:5
+ if [ "$EXISTING_VPC" != "None" ]; then
+     ~
Missing type name after '['.
At line:45 char:7
+     --region "$REGION" \
+       ~
Missing expression after unary operator '--'.
At line:45 char:7
+     --region "$REGION" \
+       ~~~~~~
Unexpected token 'region' in expression or 
statement.
At line:46 char:7
+     --vpc-ids "$VPC_ID"
+       ~
Missing expression after unary operator '--'.
At line:46 char:7
+     --vpc-ids "$VPC_ID"
+       ~~~~~~~
Unexpected token 'vpc-ids' in expression or 
statement.
At line:53 char:7
+     --region "$REGION" \
+       ~
Missing expression after unary operator '--'.
At line:53 char:7
+     --region "$REGION" \
+       ~~~~~~
Unexpected token 'region' in expression or 
statement.
At line:54 char:7
+     --vpc-id "$VPC_ID" \
+       ~
Missing expression after unary operator '--'.
At line:54 char:7
+     --vpc-id "$VPC_ID" \
+       ~~~~~~
Unexpected token 'vpc-id' in expression or 
statement.
Not all parse errors were reported.  Correct 
the reported errors and try again.
    + CategoryInfo          : ParserError: ( 
   :) [], ParentContainsErrorRecordExceptio  
  n
    + FullyQualifiedErrorId : MissingOpenPar 
   enthesisInIfStatement
 
PS C:\Users\Lenovo\Desktop\Advanced-CloudWatch-Monitoring> 