select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2, 
  (select student_id3 from students)
     as c3, 
  73 as c4, 
  subq_0.c1 as c5, 
  subq_0.c1 as c6, 
  subq_0.c1 as c7, 
  subq_0.c0 as c8, 
  subq_0.c0 as c9, 
  (select ttt from students3)
     as c10, 
  (select xxxxxxxx from students3)
     as c11, 
  subq_0.c0 as c12, 
  subq_0.c1 as c13, 
  subq_0.c1 as c14, 
  subq_0.c1 as c15, 
  NOT
-- 1626923502
(
    subq_0.c1) as c16, 
  subq_0.c1 as c17, 
  subq_0.c1 as c18, 
  subq_0.c1 as c19
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_0.student_id4 as c1
      from 
        students3 as ref_0
              left join students as ref_1
                inner join students as ref_2
                on ((select ttt from students3)
                       <=
-- 1281205147
 (select ttt from students3)
                      )
              on (ref_0.ttt LIKE
-- 1857276549
 ref_1.student_id)
            right join students3 as ref_3
              inner join students as ref_4
              on (((1<>1)) 
                  and ((1=1)))
            on (ref_1.student_id = ref_3.student_id4 )
          inner join students3 as ref_5
            inner join students3 as ref_6
            on (ref_6.student_id4 &
-- 446255756
 ref_5.ttt)
          on (ref_0.ttt *
-- 1860996496
 ref_5.ttt)
      where ref_3.xxxxxxxx XOR
-- 496452140
 ref_0.ttt) as subq_0
where (select ttt from students3)
     XOR
-- 1913338638
 case when subq_0.c0 MOD
-- 1787171368
 VALUES
-- 1235137619
(
        subq_0.c1) then case when (1=1) then cot
-- 2146171124
(
        encode
-- 336665796
(
          subq_0.c0,
          subq_0.c0)) else cot
-- 2146171124
(
        encode
-- 336665796
(
          subq_0.c0,
          subq_0.c0)) end
       else case when (1=1) then cot
-- 2146171124
(
        encode
-- 336665796
(
          subq_0.c0,
          subq_0.c0)) else cot
-- 2146171124
(
        encode
-- 336665796
(
          subq_0.c0,
          subq_0.c0)) end
       end
    