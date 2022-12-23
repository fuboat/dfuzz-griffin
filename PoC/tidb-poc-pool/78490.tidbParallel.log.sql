select  
  (select student_id from students)
     as c0, 
  subq_0.c0 as c1
from 
  (select  
        ref_1.ttt as c0
      from 
        students3 as ref_0
            right join students3 as ref_1
            on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
          inner join students3 as ref_2
            left join students as ref_3
            on (((ref_3.student_id2 !=
-- 1770016228
 null) 
                  or (ref_2.xxxxxxxx =
-- 1193023162
 ref_2.xxxxxxxx)) 
                and (null >
-- 865713968
 ref_3.student_id2))
          on (ref_2.xxxxxxxx >=
-- 146867102
 ref_0.xxxxxxxx)
      where (select student_id from students)
           is NULL) as subq_0
where case when EXISTS (
      select  
          ref_4.student_id4 as c0, 
          ref_5.student_id as c1, 
          subq_0.c0 as c2, 
          ref_4.student_id4 as c3, 
          ref_4.student_id4 as c4
        from 
          students3 as ref_4
            inner join students as ref_5
            on (ref_5.student_id3 %
-- 1016685695
 null)
        where ((((select ttt from students3)
                   ||
-- 1279899975
 ref_4.xxxxxxxx) 
              and ((1<>1))) 
            or ((1=1))) 
          or ((select student_id from students)
               is NULL)) then mod
-- 666727347
(
      case when subq_0.c0 is not NULL then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      VALUES
-- 738153978
(
        subq_0.c0)) else mod
-- 666727347
(
      case when subq_0.c0 is not NULL then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      VALUES
-- 738153978
(
        subq_0.c0)) end
     =
-- 377343408
 97