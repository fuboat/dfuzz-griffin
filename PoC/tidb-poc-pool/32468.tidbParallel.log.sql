select  
  subq_0.c0 as c0, 
  case when (1<>1) then case when case when subq_1.c1 ||
-- 819584238
 null then subq_1.c9 else subq_1.c9 end
           is NULL then subq_0.c0 else subq_0.c0 end
       else case when case when subq_1.c1 ||
-- 819584238
 null then subq_1.c9 else subq_1.c9 end
           is NULL then subq_0.c0 else subq_0.c0 end
       end
     as c1, 
  subq_1.c1 as c2
from 
  (select  
          ref_1.student_id4 as c0
        from 
          students as ref_0
            right join students3 as ref_1
            on (ref_0.student_id2 = ref_1.student_id4 )
        where ref_0.student_id2 <=
-- 2004627902
 ref_1.student_id4) as subq_0
    left join (select  
          ref_2.student_id4 as c0, 
          ref_5.student_id as c1, 
          ref_5.student_id2 as c2, 
          ref_4.student_id as c3, 
          ref_5.student_id2 as c4, 
          ref_3.xxxxxxxx as c5, 
          ref_5.student_id as c6, 
          ref_5.student_id3 as c7, 
          ref_2.student_id4 as c8, 
          ref_4.student_id3 as c9
        from 
          students3 as ref_2
            inner join students3 as ref_3
              inner join students as ref_4
                inner join students as ref_5
                on (null XOR
-- 751713665
 ref_5.student_id3)
              on (ref_4.student_id3 is NULL)
            on ((1<>1))
        where ref_2.xxxxxxxx ^
-- 41155977
 ref_4.student_id) as subq_1
    on (((1<>1)) 
        and (subq_1.c7 !=
-- 1023421465
 subq_1.c5))
where nullif(subq_1.c5,
    subq_1.c5) %
-- 1373191096
 VALUES
-- 844988156
(
    subq_1.c5)