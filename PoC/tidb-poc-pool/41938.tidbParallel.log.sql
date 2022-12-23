select  
  case when EXISTS (
      select  
          ref_8.ttt as c0, 
          ref_8.xxxxxxxx as c1
        from 
          students3 as ref_8
        where ref_8.ttt is not NULL) then subq_0.c0 else subq_0.c0 end
     as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  case when coalesce(null,
        null) *
-- 1320277392
 (select xxxxxxxx from students3)
         then subq_0.c0 else subq_0.c0 end
     as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8, 
  (select student_id from students)
     as c9, 
  subq_0.c0 as c10, 
  subq_0.c0 as c11, 
  (select student_id2 from students)
     as c12, 
  COT
-- 622542609
(
    subq_0.c0) as c13, 
  subq_0.c0 as c14, 
  case when subq_0.c0 LIKE
-- 87562551
 null then subq_0.c0 else subq_0.c0 end
     as c15, 
  coalesce(subq_0.c0,
    subq_0.c0) as c16, 
  subq_0.c0 as c17
from 
  (select  
        ref_7.student_id3 as c0
      from 
        students as ref_0
            left join students as ref_1
            on (ref_0.student_id2 = ref_1.student_id )
          inner join students3 as ref_2
              inner join students3 as ref_3
              on (ref_2.student_id4 <=
-- 1700684580
 (select ttt from students3)
                    )
            inner join students as ref_4
              right join students as ref_5
                  left join students3 as ref_6
                  on ((1=1))
                left join students as ref_7
                on (ref_6.xxxxxxxx *
-- 667832997
 ref_5.student_id2)
              on (ref_7.student_id AND
-- 44495950
 ref_6.xxxxxxxx)
            on (ref_3.ttt OR
-- 1531673052
 null)
          on (ref_7.student_id %
-- 926987596
 ref_2.ttt)
      where ref_4.student_id3 is NULL) as subq_0
where round
-- 873641024
(
    ltrim
-- 37621714
(
      VALUES
-- 822660461
(
        subq_0.c0)),
    subq_0.c0) >
-- 1421794919
 subq_0.c0