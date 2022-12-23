select  
  atan2
-- 1326206371
(
    subq_1.c0,
    coalesce((select ttt from students3)
        ,
      bit_length
-- 1780419494
(
        subq_1.c0))) as c0, 
  63 as c1, 
  coalesce(subq_1.c0,
    subq_1.c0) as c2, 
  subq_1.c0 as c3, 
  subq_1.c0 as c4, 
  case when subq_1.c1 LIKE
-- 70636429
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
     as c5
from 
  (select  
        subq_0.c0 as c0, 
        case when ((subq_0.c0 is NULL) 
              or ((1=1))) 
            and (((subq_0.c0 LIKE
-- 2416949
 ref_2.student_id3) 
                or (subq_0.c0 <>
-- 1065103348
 subq_0.c0)) 
              and (subq_0.c0 XOR
-- 1025533459
 subq_0.c2)) then ref_1.student_id3 else ref_1.student_id3 end
           as c1
      from 
        students3 as ref_0
              left join students as ref_1
              on (null XOR
-- 37487770
 ref_0.ttt)
            left join students as ref_2
            on (ref_2.student_id &
-- 491705403
 ref_2.student_id3)
          left join (select  
                ref_3.xxxxxxxx as c0, 
                ref_3.student_id4 as c1, 
                ref_3.student_id4 as c2
              from 
                students3 as ref_3
              where ((ref_3.ttt MOD
-- 1433102829
 ref_3.ttt) 
                  or (((ref_3.ttt XOR
-- 126107205
 ref_3.xxxxxxxx) 
                      and (ref_3.ttt >
-- 1896306640
 ref_3.student_id4)) 
                    or (EXISTS (
                      select  
                          ref_4.student_id3 as c0, 
                          ref_4.student_id3 as c1, 
                          (select student_id from students)
                             as c2
                        from 
                          students as ref_4
                        where ref_3.xxxxxxxx LIKE
-- 2416949
 ref_4.student_id3)))) 
                or (ref_3.xxxxxxxx >
-- 630668850
 ref_3.ttt)) as subq_0
          on ((1=1))
      where ((1<>1)) 
        or (((EXISTS (
              select  
                  ref_2.student_id3 as c0, 
                  ref_0.ttt as c1, 
                  subq_0.c2 as c2, 
                  ref_0.ttt as c3, 
                  79 as c4, 
                  (select student_id2 from students)
                     as c5
                from 
                  students3 as ref_5
                where (EXISTS (
                    select  
                        subq_0.c1 as c0, 
                        subq_0.c1 as c1, 
                        ref_1.student_id3 as c2, 
                        ref_5.xxxxxxxx as c3, 
                        ref_5.student_id4 as c4, 
                        subq_0.c2 as c5, 
                        subq_0.c2 as c6, 
                        ref_6.student_id2 as c7, 
                        ref_6.student_id2 as c8, 
                        ref_6.student_id as c9
                      from 
                        students as ref_6
                      where EXISTS (
                        select  
                            subq_0.c2 as c0, 
                            subq_0.c0 as c1, 
                            ref_5.student_id4 as c2, 
                            ref_2.student_id2 as c3, 
                            subq_0.c0 as c4, 
                            ref_0.xxxxxxxx as c5, 
                            ref_1.student_id3 as c6, 
                            ref_5.student_id4 as c7, 
                            ref_6.student_id as c8, 
                            subq_0.c0 as c9, 
                            ref_1.student_id3 as c10, 
                            ref_1.student_id3 as c11, 
                            ref_6.student_id as c12, 
                            ref_0.xxxxxxxx as c13, 
                            ref_7.ttt as c14, 
                            ref_7.ttt as c15, 
                            subq_0.c1 as c16, 
                            (select student_id3 from students)
                               as c17
                          from 
                            students3 as ref_7
                          where (1<>1)))) 
                  and (ref_2.student_id2 OR
-- 318561886
 ref_5.student_id4))) 
            or (ref_2.student_id3 is NULL)) 
          and ((EXISTS (
              select  
                  ref_0.xxxxxxxx as c0, 
                  ref_1.student_id2 as c1, 
                  ref_2.student_id2 as c2, 
                  ref_0.xxxxxxxx as c3, 
                  subq_0.c2 as c4, 
                  ref_8.student_id4 as c5, 
                  ref_8.ttt as c6, 
                  ref_2.student_id2 as c7, 
                  ref_0.student_id4 as c8, 
                  subq_0.c2 as c9
                from 
                  students3 as ref_8
                where (1<>1))) 
            or (ref_1.student_id XOR
-- 478034945
 ref_0.ttt)))) as subq_1
where PERIOD_ADD
-- 542090057
(
    case when (subq_1.c0 =
-- 780821396
 case when ((subq_1.c0 >=
-- 1129033333
 (select ttt from students3)
                    ) 
                or ((select ttt from students3)
                     <>
-- 937370163
 (select student_id4 from students3)
                    )) 
              and (subq_1.c0 AND
-- 31308902
 subq_1.c1) then subq_1.c1 else subq_1.c1 end
            ) 
        and (subq_1.c1 XOR
-- 478034945
 (select ttt from students3)
            ) then ceiling
-- 1379160558
(
        subq_1.c1) else ceiling
-- 1379160558
(
        subq_1.c1) end
      ,
    coalesce(null,
      ln
-- 256825559
(
        subq_1.c0))) OR
-- 1281830857
 case when subq_1.c0 is not NULL then VALUES
-- 146266066
(
      subq_1.c0) else VALUES
-- 146266066
(
      subq_1.c0) end
    