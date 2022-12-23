select  
  ref_4.ttt as c0, 
  subq_0.c1 as c1, 
  subq_0.c2 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_1.xxxxxxxx as c1, 
            (select student_id2 from students)
               as c2
          from 
            students3 as ref_0
              right join students3 as ref_1
              on (ref_1.ttt !=
-- 893510179
 ref_0.student_id4)
          where (ref_1.xxxxxxxx AND
-- 1053031425
 null) 
            or (EXISTS (
              select  
                  ref_1.ttt as c0, 
                  22 as c1, 
                  ref_0.ttt as c2, 
                  ref_1.ttt as c3, 
                  ref_2.student_id4 as c4, 
                  ref_2.ttt as c5, 
                  ref_1.ttt as c6, 
                  ref_1.ttt as c7, 
                  ref_0.ttt as c8, 
                  ref_2.xxxxxxxx as c9, 
                  ref_0.student_id4 as c10, 
                  ref_1.student_id4 as c11, 
                  ref_2.student_id4 as c12, 
                  ref_0.student_id4 as c13, 
                  ref_2.student_id4 as c14
                from 
                  students3 as ref_2
                where ref_1.student_id4 >=
-- 400721643
 ref_1.ttt))) as subq_0
      right join students3 as ref_3
        left join students3 as ref_4
          inner join students as ref_5
          on (ref_4.student_id4 = ref_5.student_id )
        on ((1=1))
      on ((select ttt from students3)
             =
-- 987036107
 subq_0.c1)
    left join (select  
          ref_8.student_id4 as c0, 
          ref_7.student_id2 as c1, 
          ref_7.student_id3 as c2, 
          ref_7.student_id2 as c3, 
          ref_7.student_id2 as c4, 
          ref_7.student_id as c5, 
          ref_7.student_id as c6
        from 
          students as ref_6
              left join students as ref_7
              on (null <
-- 1921771653
 ref_6.student_id3)
            inner join students3 as ref_8
            on (59 XOR
-- 1936057684
 ref_8.ttt)
        where ref_8.ttt <
-- 1921771653
 ref_6.student_id3) as subq_1
    on ((1=1))
where RTRIM
-- 2112600424
(
    case when ref_3.ttt OR
-- 653338564
 subq_1.c6 then subq_0.c1 else subq_0.c1 end
      ) !=
-- 346034021
 VALUES
-- 1774443701
(
    subq_1.c2)