select  
  subq_0.c5 as c0, 
  ref_0.student_id4 as c1, 
  subq_1.c0 as c2, 
  TIME_FORMAT
-- 2128482280
(
    ref_0.xxxxxxxx,
    ref_0.xxxxxxxx) as c3, 
  degrees
-- 1702286931
(
    subq_0.c8) as c4, 
  ref_1.ttt as c5, 
  case when (((1<>1)) 
        or ((1<>1))) 
      and (((ref_0.xxxxxxxx /
-- 1432114613
 subq_1.c0) 
          and ((ref_0.ttt *
-- 515530019
 subq_0.c1) 
            or (EXISTS (
              select  
                  ref_4.student_id4 as c0, 
                  subq_0.c3 as c1, 
                  subq_1.c1 as c2, 
                  ref_0.ttt as c3, 
                  subq_2.c1 as c4, 
                  ref_4.xxxxxxxx as c5, 
                  subq_2.c0 as c6, 
                  ref_0.ttt as c7, 
                  ref_5.ttt as c8, 
                  ref_4.ttt as c9, 
                  ref_10.student_id4 as c10, 
                  ref_5.ttt as c11, 
                  ref_5.student_id4 as c12, 
                  ref_10.ttt as c13, 
                  subq_2.c1 as c14
                from 
                  students3 as ref_10
                where ref_10.ttt MOD
-- 400000569
 ref_5.xxxxxxxx)))) 
        or ((select xxxxxxxx from students3)
             &
-- 1749698586
 subq_0.c9)) then subq_2.c0 else subq_2.c0 end
     as c6, 
  (select student_id3 from students)
     as c7, 
  28 as c8
from 
  students3 as ref_0
          left join students3 as ref_1
          on ((ref_0.xxxxxxxx <=
-- 707900973
 ref_0.xxxxxxxx) 
              or (((select student_id4 from students3)
                     &
-- 1474612399
 ref_0.xxxxxxxx) 
                or ((ref_0.xxxxxxxx *
-- 116087764
 ref_0.student_id4) 
                  or ((ref_0.student_id4 <>
-- 2025187190
 ref_0.ttt) 
                    and (ref_1.ttt MOD
-- 1402961682
 ref_1.student_id4)))))
        left join (select  
              ref_2.student_id as c0, 
              (select student_id3 from students)
                 as c1, 
              ref_3.student_id2 as c2, 
              ref_2.student_id as c3, 
              ref_2.student_id as c4, 
              ref_3.student_id as c5, 
              ref_3.student_id2 as c6, 
              ref_2.student_id as c7, 
              ref_2.student_id2 as c8, 
              ref_3.student_id3 as c9
            from 
              students as ref_2
                inner join students as ref_3
                on (ref_3.student_id3 ^
-- 452456682
 (select xxxxxxxx from students3)
                      )
            where (select ttt from students3)
                 =
-- 260401255
 (select xxxxxxxx from students3)
                ) as subq_0
        on (ref_0.xxxxxxxx MOD
-- 1184214677
 null)
      inner join students3 as ref_4
          inner join students3 as ref_5
          on ((ref_4.xxxxxxxx |
-- 358984857
 ref_5.student_id4) 
              or (((((1<>1)) 
                    and ((((((((1=1)) 
                                or (((1=1)) 
                                  or ((ref_5.student_id4 &&
-- 894429689
 ref_4.ttt) 
                                    and (ref_4.student_id4 ^
-- 1026413173
 ref_5.student_id4)))) 
                              and ((((1<>1)) 
                                  and ((1=1))) 
                                and ((ref_4.ttt ^
-- 394633074
 ref_5.ttt) 
                                  and (ref_4.ttt >=
-- 982936784
 ref_5.xxxxxxxx)))) 
                            and (ref_4.ttt MOD
-- 1402961682
 ref_4.student_id4)) 
                          or (ref_5.xxxxxxxx XOR
-- 2039723618
 ref_4.xxxxxxxx)) 
                        or ((select ttt from students3)
                             >
-- 1414647625
 ref_4.ttt)) 
                      and (((1=1)) 
                        and (ref_5.xxxxxxxx is not NULL)))) 
                  or (ref_5.ttt MOD
-- 1402961682
 ref_4.student_id4)) 
                or ((ref_5.ttt *
-- 2077486715
 ref_4.xxxxxxxx) 
                  or (((1=1)) 
                    and (ref_4.ttt /
-- 841148365
 ref_5.ttt)))))
        right join (select  
              ref_6.student_id as c0, 
              ref_6.student_id as c1
            from 
              students as ref_6
            where (42 AND
-- 235649157
 ref_6.student_id2) 
              or (null <=
-- 87755422
 (select ttt from students3)
                  )) as subq_1
        on (ref_4.xxxxxxxx is NULL)
      on (subq_1.c1 <>
-- 2025187190
 ref_1.ttt)
    left join (select  
          case when ref_8.student_id2 is not NULL then ref_8.student_id3 else ref_8.student_id3 end
             as c0, 
          ref_9.student_id3 as c1
        from 
          students as ref_7
            left join students as ref_8
              inner join students as ref_9
              on ((ref_8.student_id3 is NULL) 
                  or (ref_8.student_id3 |
-- 1931513970
 ref_8.student_id))
            on ((1<>1))
        where ref_7.student_id3 is not NULL) as subq_2
    on (ref_0.ttt XOR
-- 1541027284
 subq_1.c1)
where nullif(subq_0.c9,
    subq_1.c0) *
-- 1622597488
 VALUES
-- 962564682
(
    ref_0.student_id4)