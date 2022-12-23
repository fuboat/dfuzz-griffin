select  
  case when (1=1) then POWER
-- 168049775
(
      ref_4.xxxxxxxx,
      subq_0.c12) else POWER
-- 168049775
(
      ref_4.xxxxxxxx,
      subq_0.c12) end
     as c0, 
  ref_3.student_id2 as c1, 
  ref_4.student_id4 as c2
from 
  (select  
          ref_1.student_id4 as c0, 
          ref_0.student_id4 as c1, 
          ref_1.ttt as c2, 
          ref_0.xxxxxxxx as c3, 
          (select student_id from students)
             as c4, 
          (select xxxxxxxx from students3)
             as c5, 
          ref_0.ttt as c6, 
          case when ref_1.xxxxxxxx /
-- 357424002
 ref_0.student_id4 then 76 else 76 end
             as c7, 
          ref_1.xxxxxxxx as c8, 
          ref_0.ttt as c9, 
          ref_1.ttt as c10, 
          case when ref_1.ttt <
-- 821783918
 ref_2.ttt then ref_2.student_id4 else ref_2.student_id4 end
             as c11, 
          ref_1.xxxxxxxx as c12, 
          ref_2.ttt as c13, 
          (select student_id4 from students3)
             as c14, 
          ref_1.student_id4 as c15, 
          ref_2.student_id4 as c16
        from 
          students3 as ref_0
            left join students3 as ref_1
              right join students3 as ref_2
              on (ref_2.student_id4 %
-- 1204116154
 57)
            on (ref_0.xxxxxxxx MOD
-- 829512579
 (select xxxxxxxx from students3)
                  )
        where ref_1.student_id4 !=
-- 1786741147
 ref_1.student_id4) as subq_0
    inner join students as ref_3
        left join students3 as ref_4
        on (ref_3.student_id is not NULL)
      right join students as ref_5
      on ((EXISTS (
            select  
                10 as c0, 
                (select ttt from students3)
                   as c1, 
                ref_3.student_id3 as c2, 
                ref_3.student_id as c3, 
                ref_6.student_id3 as c4, 
                ref_5.student_id2 as c5, 
                ref_3.student_id2 as c6, 
                ref_5.student_id3 as c7, 
                ref_5.student_id2 as c8, 
                ref_5.student_id3 as c9
              from 
                students as ref_6
              where ref_5.student_id is not NULL)) 
          or (ref_4.ttt MOD
-- 611828742
 ref_4.ttt))
    on (((subq_0.c10 <
-- 821783918
 subq_0.c2) 
          and (subq_0.c5 >
-- 1705923420
 subq_0.c11)) 
        or ((((1<>1)) 
            and (ref_4.xxxxxxxx ||
-- 1044046910
 subq_0.c0)) 
          or (subq_0.c0 <
-- 1347838448
 ref_4.xxxxxxxx)))
where (subq_0.c12 is not NULL) 
  or ((VALUES
-- 1865489061
(
        ref_4.ttt) <>
-- 125526001
 subq_0.c10) 
    and ((log
-- 384399176
(
          (select ttt from students3)
            ,
          subq_0.c5) >=
-- 676568365
 (select student_id4 from students3)
          ) 
      and (subq_0.c10 OR
-- 653140471
 (select xxxxxxxx from students3)
          )))