select  
  subq_0.c9 as c0, 
  subq_2.c5 as c1, 
  subq_2.c10 as c2, 
  case when (case when (subq_1.c3 is not NULL) 
            or (subq_2.c2 <=
-- 745425661
 subq_2.c6) then subq_0.c6 else subq_0.c6 end
           !=
-- 1726956429
 subq_2.c2) 
      and (subq_1.c1 XOR
-- 1584710873
 (select ttt from students3)
          ) then subq_2.c2 else subq_2.c2 end
     as c3, 
  subq_1.c1 as c4, 
  subq_1.c1 as c5, 
  subq_2.c7 as c6, 
  subq_1.c3 as c7, 
  subq_1.c1 as c8, 
  case when subq_2.c2 OR
-- 885799631
 subq_0.c6 then subq_0.c3 else subq_0.c3 end
     as c9, 
  (select student_id4 from students3)
     as c10
from 
  (select  
          ref_1.student_id2 as c0, 
          (select ttt from students3)
             as c1, 
          ref_1.student_id2 as c2, 
          ref_0.student_id4 as c3, 
          ref_0.xxxxxxxx as c4, 
          ref_1.student_id as c5, 
          ref_0.xxxxxxxx as c6, 
          ref_0.xxxxxxxx as c7, 
          ref_0.ttt as c8, 
          (select student_id2 from students)
             as c9, 
          ref_0.student_id4 as c10, 
          ref_1.student_id3 as c11, 
          ref_1.student_id3 as c12, 
          (select student_id2 from students)
             as c13, 
          ref_0.student_id4 as c14
        from 
          students3 as ref_0
            left join students as ref_1
            on (ref_0.student_id4 = ref_1.student_id )
        where case when (1=1) then ref_1.student_id else ref_1.student_id end
             &
-- 1918502651
 ref_1.student_id2) as subq_0
    right join (select  
            ref_2.student_id4 as c0, 
            ref_2.student_id4 as c1, 
            ref_2.student_id4 as c2, 
            ref_2.xxxxxxxx as c3
          from 
            students3 as ref_2
          where ((ref_2.ttt %
-- 1125898167
 ref_2.ttt) 
              or (ref_2.ttt <=
-- 889023311
 ref_2.ttt)) 
            and (ref_2.student_id4 *
-- 1760243555
 24)) as subq_1
      inner join (select  
            ref_5.student_id3 as c0, 
            ref_5.student_id2 as c1, 
            ref_4.ttt as c2, 
            ref_4.student_id4 as c3, 
            ref_3.student_id3 as c4, 
            ref_3.student_id3 as c5, 
            ref_5.student_id3 as c6, 
            ref_5.student_id as c7, 
            ref_3.student_id2 as c8, 
            ref_5.student_id2 as c9, 
            ref_5.student_id3 as c10
          from 
            students as ref_3
              inner join students3 as ref_4
                  inner join students as ref_5
                  on (ref_4.ttt MOD
-- 410409117
 ref_4.xxxxxxxx)
                inner join students3 as ref_6
                on (((null <=
-- 745425661
 ref_5.student_id3) 
                      or (ref_5.student_id2 =
-- 1797073940
 ref_6.student_id4)) 
                    or (((1<>1)) 
                      and (ref_4.xxxxxxxx >
-- 105575579
 ref_6.student_id4)))
              on (ref_3.student_id2 LIKE
-- 1455590964
 ref_5.student_id3)
          where ref_4.ttt |
-- 1605539862
 (select xxxxxxxx from students3)
              ) as subq_2
      on ((select xxxxxxxx from students3)
             LIKE
-- 1219407971
 subq_2.c2)
    on (subq_0.c5 = subq_1.c0 )
where (VALUES
-- 1675439379
(
      subq_2.c9) |
-- 628974580
 subq_2.c1) 
  or (subq_0.c1 is not NULL)