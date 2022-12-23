select  
  subq_0.c4 as c0, 
  subq_0.c3 as c1, 
  (select student_id3 from students)
     as c2
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        ref_5.student_id2 as c1, 
        ref_7.xxxxxxxx as c2, 
        ref_4.student_id as c3, 
        63 as c4, 
        (select student_id4 from students3)
           as c5
      from 
        students3 as ref_0
                inner join students3 as ref_1
                on (ref_1.student_id4 *
-- 944795869
 ref_1.student_id4)
              inner join students3 as ref_2
              on (ref_0.xxxxxxxx =
-- 681185764
 ref_2.xxxxxxxx)
            left join students3 as ref_3
            on (ref_2.student_id4 =
-- 1397128771
 null)
          inner join students as ref_4
              right join students as ref_5
              on ((select xxxxxxxx from students3)
                     =
-- 681185764
 (select xxxxxxxx from students3)
                    )
            right join students3 as ref_6
              inner join students3 as ref_7
              on (ref_6.xxxxxxxx = ref_7.xxxxxxxx )
            on ((select ttt from students3)
                   MOD
-- 1012869366
 ref_7.xxxxxxxx)
          on (ref_2.ttt = ref_6.ttt )
      where ((ref_7.ttt !=
-- 81735125
 ref_3.xxxxxxxx) 
          or ((EXISTS (
              select  
                  ref_2.ttt as c0, 
                  ref_8.student_id2 as c1, 
                  ref_5.student_id as c2, 
                  ref_0.xxxxxxxx as c3, 
                  (select student_id3 from students)
                     as c4, 
                  ref_3.xxxxxxxx as c5, 
                  ref_8.student_id as c6, 
                  ref_8.student_id2 as c7, 
                  ref_6.xxxxxxxx as c8, 
                  ref_6.ttt as c9
                from 
                  students as ref_8
                where ref_5.student_id is NULL)) 
            or (((EXISTS (
                  select  
                      ref_1.xxxxxxxx as c0, 
                      69 as c1, 
                      ref_9.student_id2 as c2, 
                      ref_9.student_id2 as c3, 
                      ref_7.xxxxxxxx as c4, 
                      ref_5.student_id3 as c5, 
                      ref_4.student_id as c6, 
                      ref_6.student_id4 as c7, 
                      ref_2.xxxxxxxx as c8
                    from 
                      students as ref_9
                    where ref_9.student_id3 is NULL)) 
                or (ref_0.ttt LIKE
-- 1704783593
 ref_5.student_id)) 
              and (((1=1)) 
                or (ref_7.ttt ||
-- 1485381380
 ref_6.xxxxxxxx))))) 
        and (ref_2.student_id4 ^
-- 198713221
 ref_7.ttt)) as subq_0
where case when (select student_id4 from students3)
         %
-- 1299024120
 case when subq_0.c1 >=
-- 554904603
 (select ttt from students3)
             then JSON_ARRAY
-- 1615432184
(
          case when subq_0.c5 AND
-- 747868190
 null then null else null end
            ,
          VALUES
-- 1932773725
(
            subq_0.c5)) else JSON_ARRAY
-- 1615432184
(
          case when subq_0.c5 AND
-- 747868190
 null then null else null end
            ,
          VALUES
-- 1932773725
(
            subq_0.c5)) end
         then (select ttt from students3)
       else (select ttt from students3)
       end
     ||
-- 1485381380
 subq_0.c2