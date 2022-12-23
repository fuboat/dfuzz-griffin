select  
  ref_8.ttt as c0, 
  ref_7.student_id as c1, 
  ref_7.student_id as c2, 
  ref_7.student_id as c3, 
  30 as c4, 
  ref_8.student_id4 as c5
from 
  (select  
              ref_1.student_id3 as c0, 
              ref_0.student_id4 as c1, 
              ref_0.ttt as c2, 
              ref_1.student_id as c3
            from 
              students3 as ref_0
                inner join students as ref_1
                on (ref_1.student_id &
-- 304480086
 ref_0.ttt)
            where ((EXISTS (
                  select  
                      ref_2.student_id3 as c0, 
                      ref_0.ttt as c1, 
                      ref_0.ttt as c2, 
                      100 as c3, 
                      ref_2.student_id as c4, 
                      ref_1.student_id as c5, 
                      ref_0.ttt as c6, 
                      ref_0.xxxxxxxx as c7, 
                      ref_2.student_id3 as c8, 
                      ref_0.ttt as c9, 
                      ref_0.xxxxxxxx as c10, 
                      3 as c11, 
                      ref_1.student_id2 as c12, 
                      ref_0.student_id4 as c13, 
                      ref_0.student_id4 as c14, 
                      ref_2.student_id as c15, 
                      ref_0.student_id4 as c16, 
                      ref_0.student_id4 as c17, 
                      ref_0.student_id4 as c18, 
                      (select student_id4 from students3)
                         as c19
                    from 
                      students as ref_2
                    where (1<>1))) 
                or (EXISTS (
                  select  
                      ref_1.student_id2 as c0, 
                      (select ttt from students3)
                         as c1, 
                      ref_0.student_id4 as c2, 
                      ref_1.student_id2 as c3
                    from 
                      students as ref_3
                    where (1<>1)))) 
              and (ref_1.student_id3 &
-- 304480086
 ref_0.ttt)) as subq_0
        right join students3 as ref_4
        on (ref_4.xxxxxxxx /
-- 164136554
 ref_4.xxxxxxxx)
      left join students as ref_5
      on ((ref_4.ttt is NULL) 
          or ((subq_0.c0 MOD
-- 1015399722
 subq_0.c2) 
            and (subq_0.c2 LIKE
-- 1755649752
 subq_0.c2)))
    right join students as ref_6
      inner join students as ref_7
        right join students3 as ref_8
        on (ref_8.ttt !=
-- 378115096
 ref_8.ttt)
      on ((ref_6.student_id2 is NULL) 
          and (ref_8.ttt |
-- 1523244070
 ref_8.xxxxxxxx))
    on ((1<>1))
where (((1<>1)) 
    or (VALUES
-- 899083550
(
        ref_8.ttt) MOD
-- 2045156839
 (select ttt from students3)
        )) 
  or (((case when (ref_6.student_id >
-- 1873928187
 ref_8.student_id4) 
            and (ref_4.student_id4 >=
-- 1990185898
 ref_4.xxxxxxxx) then ref_8.ttt else ref_8.ttt end
           <>
-- 1567617845
 ref_4.ttt) 
      or ((ref_7.student_id <
-- 250786360
 ref_7.student_id) 
        and (ref_4.student_id4 is NULL))) 
    and (case when (ref_8.xxxxxxxx <=
-- 883843424
 ref_6.student_id) 
          or (ref_8.xxxxxxxx >
-- 1169730360
 ref_6.student_id3) then ref_8.xxxxxxxx else ref_8.xxxxxxxx end
         >
-- 1819933772
 subq_0.c2))