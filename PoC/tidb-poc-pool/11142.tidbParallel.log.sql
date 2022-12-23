select  
  subq_1.c2 as c0, 
  subq_1.c5 as c1, 
  subq_1.c3 as c2, 
  (select xxxxxxxx from students3)
     as c3
from 
  (select  
        subq_0.c2 as c0, 
        subq_0.c1 as c1, 
        subq_0.c1 as c2, 
        subq_0.c2 as c3, 
        subq_0.c0 as c4, 
        subq_0.c2 as c5, 
        coalesce(subq_0.c1,
          subq_0.c1) as c6, 
        (select student_id4 from students3)
           as c7, 
        subq_0.c2 as c8, 
        subq_0.c2 as c9
      from 
        (select  
              ref_0.student_id4 as c0, 
              ref_0.student_id4 as c1, 
              ref_0.xxxxxxxx as c2
            from 
              students3 as ref_0
            where ref_0.ttt <=
-- 396473730
 ref_0.student_id4) as subq_0
      where subq_0.c2 <
-- 392035568
 subq_0.c2) as subq_1
where EXISTS (
  select  
      (select xxxxxxxx from students3)
         as c0, 
      ref_3.student_id4 as c1, 
      ref_7.student_id2 as c2, 
      (select student_id from students)
         as c3, 
      ref_3.student_id4 as c4, 
      ref_5.xxxxxxxx as c5, 
      ref_2.student_id4 as c6
    from 
      students as ref_1
        right join students3 as ref_2
                inner join students3 as ref_3
                  inner join students as ref_4
                  on ((1<>1))
                on ((select ttt from students3)
                       OR
-- 1386418627
 subq_1.c4)
              inner join students3 as ref_5
              on (ref_4.student_id2 = ref_5.student_id4 )
            left join students3 as ref_6
            on (subq_1.c9 /
-- 1395235128
 subq_1.c3)
          right join students as ref_7
            inner join students3 as ref_8
            on ((1=1))
          on (ref_8.ttt ||
-- 765326717
 ref_7.student_id)
        on (((ref_3.ttt %
-- 1059961393
 ref_3.ttt) 
              and ((ref_5.xxxxxxxx =
-- 1635905385
 null) 
                and (ref_7.student_id3 *
-- 338888228
 ref_6.xxxxxxxx))) 
            and (ref_5.ttt !=
-- 1804289383
 ref_2.ttt))
    where ref_5.ttt MOD
-- 1450956042
 coalesce(VALUES
-- 103827878
(
          ref_7.student_id2),
        ref_8.ttt))