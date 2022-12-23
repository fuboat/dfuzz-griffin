select  
  ref_3.student_id as c0, 
  ref_1.student_id3 as c1, 
  ref_4.student_id2 as c2, 
  ref_4.student_id3 as c3, 
  ref_0.student_id as c4, 
  nullif(subq_0.c1,
    subq_0.c1) as c5, 
  ref_3.student_id as c6, 
  ref_0.student_id as c7, 
  ref_0.student_id2 as c8, 
  ref_3.student_id3 as c9, 
  ref_0.student_id3 as c10
from 
  students as ref_0
          left join students as ref_1
          on (EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_2.student_id3 as c1, 
                  ref_2.student_id2 as c2, 
                  ref_2.student_id2 as c3, 
                  ref_1.student_id as c4, 
                  98 as c5, 
                  ref_0.student_id3 as c6, 
                  (select xxxxxxxx from students3)
                     as c7, 
                  ref_0.student_id3 as c8, 
                  (select xxxxxxxx from students3)
                     as c9, 
                  (select student_id3 from students)
                     as c10, 
                  ref_1.student_id3 as c11, 
                  ref_0.student_id as c12, 
                  (select student_id3 from students)
                     as c13
                from 
                  students as ref_2
                where (select ttt from students3)
                     &
-- 1915968035
 null))
        right join students as ref_3
        on ((ref_3.student_id &
-- 496304709
 ref_3.student_id2) 
            or (ref_3.student_id2 is not NULL))
      right join students as ref_4
      on (ref_3.student_id2 <
-- 2080625176
 ref_1.student_id)
    left join (select  
          ref_6.ttt as c0, 
          ref_6.ttt as c1, 
          ref_6.ttt as c2, 
          ref_6.ttt as c3
        from 
          students as ref_5
            inner join students3 as ref_6
            on (ref_5.student_id = ref_6.student_id4 )
        where ref_5.student_id2 is NULL) as subq_0
    on ((select ttt from students3)
           =
-- 768792167
 null)
where ((subq_0.c0 is NULL) 
    or (CONCAT
-- 670272122
(
        case when ref_1.student_id3 is NULL then subq_0.c3 else subq_0.c3 end
          ) /
-- 1617368246
 VALUES
-- 520235076
(
        subq_0.c3))) 
  or (ref_0.student_id2 is not NULL)