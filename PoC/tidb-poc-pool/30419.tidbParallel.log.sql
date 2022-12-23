select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  73 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10, 
  subq_0.c0 as c11
from 
  (select  
        ref_0.ttt as c0
      from 
        students3 as ref_0
            inner join students3 as ref_1
              left join students as ref_2
              on (ref_1.xxxxxxxx is NULL)
            on ((1=1))
          inner join students as ref_3
            right join students as ref_4
              right join students as ref_5
              on ((1<>1))
            on (ref_3.student_id2 = ref_5.student_id )
          on (ref_2.student_id = ref_3.student_id )
      where ref_5.student_id2 !=
-- 35005211
 ref_1.xxxxxxxx) as subq_0
where (coalesce(nullif((select student_id from students)
          ,
        (select student_id from students)
          ),
      case when EXISTS (
          select  
              78 as c0, 
              subq_0.c0 as c1
            from 
              students3 as ref_6
            where ref_6.xxxxxxxx XOR
-- 410228794
 ref_6.xxxxxxxx) then 86 else 86 end
        ) AND
-- 1144278050
 case when ((select xxxxxxxx from students3)
             <=
-- 2113903881
 case when (select student_id from students)
                 &
-- 752392754
 90 then (select student_id4 from students3)
               else (select student_id4 from students3)
               end
            ) 
        or (((select xxxxxxxx from students3)
               ||
-- 524305153
 (select student_id4 from students3)
              ) 
          and (null /
-- 1909002904
 (select student_id from students)
              )) then 34 else 34 end
      ) 
  or (case when ((select student_id3 from students)
             is not NULL) 
        or (subq_0.c0 =
-- 697517721
 91) then VALUES
-- 1612071710
(
        subq_0.c0) else VALUES
-- 1612071710
(
        subq_0.c0) end
       LIKE
-- 2416949
 LOG
-- 604969710
(
      subq_0.c0,
      case when ((select student_id4 from students3)
               >
-- 882160379
 null) 
          and (subq_0.c0 OR
-- 318561886
 (select student_id4 from students3)
              ) then 54 else 54 end
        ))