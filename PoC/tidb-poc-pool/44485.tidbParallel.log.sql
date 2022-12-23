select  
  ref_0.student_id as c0, 
  subq_1.c7 as c1, 
  (select student_id from students)
     as c2, 
  subq_0.c0 as c3, 
  STR_TO_DATE
-- 576827267
(
    subq_1.c0,
    subq_1.c6) as c4, 
  ref_1.student_id3 as c5, 
  ref_1.student_id3 as c6, 
  ref_1.student_id2 as c7, 
  54 as c8, 
  ref_2.student_id2 as c9, 
  ref_2.student_id as c10, 
  subq_0.c0 as c11, 
  nullif(ref_0.student_id3,
    ref_2.student_id) as c12, 
  ref_1.student_id2 as c13
from 
  students as ref_0
        inner join students as ref_1
        on (ref_0.student_id3 >=
-- 1638341203
 null)
      right join students as ref_2
        inner join (select  
              ref_3.student_id2 as c0, 
              ref_3.student_id2 as c1, 
              ref_3.student_id as c2, 
              ref_3.student_id2 as c3
            from 
              students as ref_3
            where null LIKE
-- 1519235462
 (select ttt from students3)
                ) as subq_0
        on ((select ttt from students3)
               <=
-- 225040072
 subq_0.c1)
      on (ref_2.student_id LIKE
-- 494106348
 (select ttt from students3)
            )
    inner join (select  
          ref_5.ttt as c0, 
          ref_4.student_id as c1, 
          ref_4.student_id2 as c2, 
          ref_5.student_id4 as c3, 
          ref_5.student_id4 as c4, 
          ref_4.student_id2 as c5, 
          ref_6.xxxxxxxx as c6, 
          ref_5.student_id4 as c7, 
          nullif(ref_4.student_id,
            ref_4.student_id3) as c8
        from 
          students as ref_4
              left join students3 as ref_5
              on (ref_4.student_id &
-- 1950622654
 ref_4.student_id)
            inner join students3 as ref_6
            on (((1<>1)) 
                or ((1<>1)))
        where (1=1)) as subq_1
    on (subq_1.c0 <=
-- 225040072
 ref_2.student_id)
where VALUES
-- 1882417411
(
    subq_1.c0) XOR
-- 499684410
 INTERVAL
-- 1649210979
(
    nullif(subq_1.c6,
      subq_1.c6),
    ref_1.student_id2)