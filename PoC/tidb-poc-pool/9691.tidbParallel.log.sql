select  
  case when ref_7.ttt *
-- 102792423
 subq_0.c17 then subq_1.c3 else subq_1.c3 end
     as c0, 
  ref_9.student_id3 as c1, 
  ref_4.xxxxxxxx as c2, 
  ref_10.student_id2 as c3, 
  ref_10.student_id as c4, 
  ref_8.xxxxxxxx as c5, 
  ref_5.student_id2 as c6, 
  subq_1.c4 as c7, 
  subq_1.c1 as c8, 
  (select xxxxxxxx from students3)
     as c9, 
  ref_5.student_id2 as c10, 
  ref_3.student_id4 as c11, 
  ref_10.student_id as c12, 
  (select student_id3 from students)
     as c13, 
  58 as c14, 
  ref_12.student_id3 as c15, 
  subq_2.c3 as c16, 
  ref_10.student_id as c17, 
  ref_10.student_id3 as c18, 
  ref_3.xxxxxxxx as c19, 
  subq_1.c2 as c20, 
  case when ref_9.student_id AND
-- 935390716
 subq_2.c8 then case when (1<>1) then ref_7.xxxxxxxx else ref_7.xxxxxxxx end
       else case when (1<>1) then ref_7.xxxxxxxx else ref_7.xxxxxxxx end
       end
     as c21, 
  ref_5.student_id as c22, 
  ref_5.student_id as c23, 
  ref_3.ttt as c24, 
  case when ref_8.ttt &&
-- 1086186434
 case when (subq_2.c8 <>
-- 5818569
 ref_9.student_id) 
          and (null >
-- 2084271978
 ref_6.student_id3) then case when (ref_4.ttt MOD
-- 919051904
 ref_4.xxxxxxxx) 
            and (subq_1.c3 is not NULL) then null else null end
           else case when (ref_4.ttt MOD
-- 919051904
 ref_4.xxxxxxxx) 
            and (subq_1.c3 is not NULL) then null else null end
           end
         then ADDDATE
-- 1835630576
(
      subq_0.c9,
      ref_8.xxxxxxxx) else ADDDATE
-- 1835630576
(
      subq_0.c9,
      ref_8.xxxxxxxx) end
     as c25, 
  subq_1.c1 as c26
from 
  (select  
            ref_0.student_id as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id as c2, 
            32 as c3, 
            ref_0.student_id2 as c4, 
            ref_0.student_id as c5, 
            ref_0.student_id2 as c6, 
            ref_0.student_id3 as c7, 
            ref_0.student_id as c8, 
            ref_0.student_id2 as c9, 
            ref_0.student_id3 as c10, 
            ref_0.student_id3 as c11, 
            45 as c12, 
            ref_0.student_id as c13, 
            ref_0.student_id2 as c14, 
            ref_0.student_id as c15, 
            ref_0.student_id3 as c16, 
            ref_0.student_id as c17
          from 
            students as ref_0
          where ((1=1)) 
            or (25 is not NULL)) as subq_0
      right join students3 as ref_1
        inner join (select  
              ref_2.ttt as c0, 
              ref_2.xxxxxxxx as c1, 
              ref_2.xxxxxxxx as c2, 
              ref_2.student_id4 as c3, 
              ref_2.xxxxxxxx as c4
            from 
              students3 as ref_2
            where ref_2.student_id4 <>
-- 1439646991
 ref_2.ttt) as subq_1
        on ((ref_1.xxxxxxxx =
-- 1471551939
 subq_1.c0) 
            or ((ref_1.xxxxxxxx MOD
-- 1053479870
 subq_1.c4) 
              or (subq_1.c3 >=
-- 571137384
 ref_1.ttt)))
      on (null AND
-- 662177809
 ref_1.xxxxxxxx)
    left join students3 as ref_3
        inner join students3 as ref_4
            inner join students as ref_5
              left join students as ref_6
              on ((((null /
-- 667832997
 ref_5.student_id) 
                      and (null !=
-- 240738543
 (select ttt from students3)
                          )) 
                    and ((ref_5.student_id >
-- 1092224270
 ref_5.student_id3) 
                      and (ref_5.student_id <
-- 2062606633
 (select ttt from students3)
                          ))) 
                  or (ref_6.student_id is NULL))
            on (ref_4.ttt ||
-- 1056677006
 ref_4.student_id4)
          left join students3 as ref_7
          on ((ref_4.xxxxxxxx LIKE
-- 1715695020
 ref_7.xxxxxxxx) 
              and (ref_4.ttt %
-- 1261817689
 ref_6.student_id))
        on (ref_3.student_id4 >
-- 2044835613
 null)
      inner join students3 as ref_8
            inner join students as ref_9
            on (((1=1)) 
                and (((1=1)) 
                  and (ref_8.student_id4 is NULL)))
          left join students as ref_10
              inner join students as ref_11
              on (58 is NULL)
            inner join students as ref_12
            on (((select xxxxxxxx from students3)
                     XOR
-- 1434471058
 ref_10.student_id2) 
                and (ref_11.student_id3 =
-- 208218980
 null))
          on (ref_8.xxxxxxxx OR
-- 1425046326
 ref_12.student_id)
        inner join (select  
              ref_13.student_id4 as c0, 
              ref_13.ttt as c1, 
              (select student_id2 from students)
                 as c2, 
              ref_13.ttt as c3, 
              ref_13.student_id4 as c4, 
              (select student_id4 from students3)
                 as c5, 
              ref_13.xxxxxxxx as c6, 
              ref_13.student_id4 as c7, 
              ref_13.ttt as c8, 
              ref_13.xxxxxxxx as c9, 
              ref_13.student_id4 as c10, 
              ref_13.student_id4 as c11, 
              ref_13.xxxxxxxx as c12
            from 
              students3 as ref_13
            where ref_13.student_id4 &&
-- 1217568547
 ref_13.student_id4) as subq_2
        on (subq_2.c6 &&
-- 583752421
 subq_2.c8)
      on (ref_3.ttt =
-- 1059847537
 subq_2.c4)
    on (ref_1.student_id4 = ref_4.student_id4 )
where case when (1=1) then VALUES
-- 509809328
(
      ref_8.xxxxxxxx) else VALUES
-- 509809328
(
      ref_8.xxxxxxxx) end
     <=
-- 782433444
 subq_2.c1