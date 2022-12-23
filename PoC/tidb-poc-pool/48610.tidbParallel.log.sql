select  
  subq_1.c2 as c0, 
  case when EXISTS (
      select  
          ref_10.student_id4 as c0, 
          ref_10.student_id4 as c1, 
          subq_1.c0 as c2, 
          MAKEDATE
-- 212528560
(
            subq_1.c2,
            subq_1.c1) as c3, 
          ref_10.xxxxxxxx as c4, 
          subq_0.c1 as c5, 
          ref_0.ttt as c6, 
          ref_0.ttt as c7, 
          ref_0.ttt as c8, 
          1 as c9
        from 
          students3 as ref_10
        where null LIKE
-- 860516127
 null) then ref_0.ttt else ref_0.ttt end
     as c1, 
  98 as c2, 
  subq_1.c0 as c3, 
  (select ttt from students3)
     as c4, 
  case when ref_0.student_id4 LIKE
-- 1472576335
 ref_9.student_id3 then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
     as c5, 
  ref_0.student_id4 as c6, 
  case when EXISTS (
      select  
          ref_0.xxxxxxxx as c0, 
          ref_11.student_id3 as c1
        from 
          students as ref_11
        where (72 <>
-- 638422090
 ref_0.ttt) 
          or (ref_0.xxxxxxxx LIKE
-- 672655340
 ref_0.xxxxxxxx)) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
     as c7
from 
  students3 as ref_0
      right join (select  
            ref_2.xxxxxxxx as c0, 
            ref_1.ttt as c1
          from 
            students3 as ref_1
                inner join students3 as ref_2
                on (ref_1.student_id4 <>
-- 638422090
 ref_1.ttt)
              inner join students as ref_3
              on ((ref_1.xxxxxxxx LIKE
-- 561717988
 ref_2.ttt) 
                  and (ref_3.student_id2 LIKE
-- 1472576335
 ref_3.student_id))
          where (ref_2.student_id4 is NULL) 
            or (ref_1.student_id4 &
-- 1411549676
 ref_2.xxxxxxxx)) as subq_0
      on (subq_0.c1 &&
-- 959997301
 ref_0.student_id4)
    left join (select  
            ref_7.student_id2 as c0, 
            ref_6.ttt as c1, 
            ref_5.student_id as c2
          from 
            students3 as ref_4
                left join students as ref_5
                on ((((1=1)) 
                      or (ref_5.student_id2 is NULL)) 
                    and (ref_4.ttt %
-- 1059961393
 (select ttt from students3)
                        ))
              inner join students3 as ref_6
                  inner join students as ref_7
                  on (ref_7.student_id2 <
-- 740759355
 ref_6.xxxxxxxx)
                inner join students as ref_8
                on (((ref_8.student_id2 >
-- 630668850
 ref_7.student_id3) 
                      or (ref_6.ttt ^
-- 1190668363
 null)) 
                    or (((ref_6.ttt <>
-- 1850952926
 ref_6.xxxxxxxx) 
                        and (ref_8.student_id3 =
-- 780821396
 (select xxxxxxxx from students3)
                            )) 
                      or (ref_7.student_id3 *
-- 150122846
 ref_6.ttt)))
              on (ref_4.ttt is not NULL)
          where ((1=1)) 
            or (ref_6.ttt is not NULL)) as subq_1
      right join students as ref_9
      on (case when null /
-- 1909002904
 subq_1.c2 then null else null end
             MOD
-- 1297893529
 CEILING
-- 990526343
(
            subq_1.c1))
    on ((1=1))
where ((ref_9.student_id2 MOD
-- 1186631626
 VALUES
-- 540380270
(
        ref_0.ttt)) 
    and ((subq_1.c2 |
-- 272020127
 ref_0.xxxxxxxx) 
      and (case when EXISTS (
            select  
                ref_0.student_id4 as c0, 
                (select student_id2 from students)
                   as c1, 
                ref_12.ttt as c2
              from 
                students3 as ref_12
                  inner join students as ref_13
                  on (ref_12.student_id4 = ref_13.student_id )
              where subq_0.c1 LIKE
-- 860516127
 ref_0.xxxxxxxx) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
           <>
-- 1562402336
 ref_9.student_id2))) 
  and ((1=1))