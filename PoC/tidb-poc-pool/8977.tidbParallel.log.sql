select  
  case when subq_1.c0 is not NULL then subq_1.c4 else subq_1.c4 end
     as c0, 
  subq_0.c4 as c1, 
  ref_5.student_id2 as c2, 
  subq_1.c7 as c3, 
  ref_5.student_id2 as c4, 
  ref_5.student_id2 as c5, 
  (select ttt from students3)
     as c6, 
  subq_0.c1 as c7, 
  COT
-- 49183007
(
    null) as c8
from 
  (select  
          ref_3.student_id2 as c0, 
          nullif(ref_1.student_id2,
            ref_2.student_id4) as c1, 
          ref_3.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_3.student_id as c4, 
          ref_2.xxxxxxxx as c5, 
          ref_2.xxxxxxxx as c6
        from 
          students as ref_0
              inner join students as ref_1
                right join students3 as ref_2
                on (ref_1.student_id >
-- 1109495243
 ref_2.student_id4)
              on ((1<>1))
            inner join students as ref_3
            on (ref_2.ttt <=
-- 1074140385
 ref_2.ttt)
        where 72 is NULL) as subq_0
    left join (select  
            ref_4.student_id as c0, 
            ref_4.student_id as c1, 
            ref_4.student_id2 as c2, 
            ref_4.student_id2 as c3, 
            ref_4.student_id2 as c4, 
            (select student_id from students)
               as c5, 
            ref_4.student_id2 as c6, 
            (select student_id from students)
               as c7, 
            ref_4.student_id2 as c8
          from 
            students as ref_4
          where ref_4.student_id3 XOR
-- 1380424301
 (select student_id from students)
              ) as subq_1
      right join students as ref_5
      on (subq_1.c0 = ref_5.student_id )
    on (subq_1.c4 |
-- 1075785172
 coalesce(null,
          greatest
-- 1829431579
(
            subq_1.c4,
            subq_1.c4)))
where VALUES
-- 1956047886
(
    subq_0.c5) LIKE
-- 1691424345
 subq_0.c6