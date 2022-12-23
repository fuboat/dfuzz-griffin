select  
  ref_5.xxxxxxxx as c0, 
  case when EXISTS (
      select  
          coalesce(ref_3.student_id,
            subq_0.c9) as c0, 
          ref_3.student_id as c1, 
          subq_2.c3 as c2, 
          case when (ref_10.student_id is not NULL) 
              and (subq_0.c11 |
-- 65934396
 61) then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
             as c3, 
          57 as c4, 
          subq_2.c2 as c5, 
          ref_5.xxxxxxxx as c6
        from 
          students as ref_10
        where ref_10.student_id2 >=
-- 291123519
 ref_6.xxxxxxxx) then ATAN
-- 371780651
(
      subq_0.c20) else ATAN
-- 371780651
(
      subq_0.c20) end
     as c1, 
  subq_1.c1 as c2, 
  subq_2.c2 as c3, 
  subq_2.c3 as c4, 
  subq_2.c2 as c5, 
  ref_6.xxxxxxxx as c6, 
  ref_6.student_id4 as c7, 
  AES_ENCRYPT
-- 1251965469
(
    (select ttt from students3)
      ,
    ref_5.xxxxxxxx) as c8, 
  ref_3.student_id as c9, 
  subq_0.c14 as c10, 
  ref_4.student_id3 as c11, 
  ref_3.student_id2 as c12, 
  TO_SECONDS
-- 2130752746
(
    (select ttt from students3)
      ) as c13, 
  ref_6.ttt as c14, 
  ref_3.student_id as c15, 
  ref_4.student_id3 as c16, 
  ref_4.student_id2 as c17
from 
  (select  
            ref_0.student_id as c0, 
            ref_2.xxxxxxxx as c1, 
            ref_0.student_id as c2, 
            ref_1.student_id3 as c3, 
            ref_1.student_id3 as c4, 
            ref_2.student_id4 as c5, 
            ref_1.student_id2 as c6, 
            ref_1.student_id2 as c7, 
            ref_2.student_id4 as c8, 
            ref_1.student_id as c9, 
            ref_2.ttt as c10, 
            ref_2.xxxxxxxx as c11, 
            ref_0.student_id2 as c12, 
            67 as c13, 
            ref_2.student_id4 as c14, 
            ref_0.student_id2 as c15, 
            ref_1.student_id as c16, 
            ref_0.student_id3 as c17, 
            ref_2.student_id4 as c18, 
            ref_1.student_id as c19, 
            ref_2.ttt as c20, 
            ref_1.student_id as c21, 
            ref_0.student_id as c22, 
            ref_1.student_id2 as c23
          from 
            students as ref_0
              left join students as ref_1
                inner join students3 as ref_2
                on ((select student_id4 from students3)
                       >
-- 1906705458
 80)
              on (ref_0.student_id3 = ref_1.student_id )
          where ref_2.ttt %
-- 498900178
 ref_2.xxxxxxxx) as subq_0
      inner join students as ref_3
          left join students as ref_4
            right join students3 as ref_5
              inner join students3 as ref_6
              on (ref_5.student_id4 XOR
-- 1145336947
 ref_5.ttt)
            on ((select student_id from students)
                   %
-- 1522140470
 ref_4.student_id3)
          on ((select student_id4 from students3)
                 is not NULL)
        left join (select  
              ref_7.ttt as c0, 
              ref_7.xxxxxxxx as c1, 
              ref_7.ttt as c2
            from 
              students3 as ref_7
            where ref_7.student_id4 =
-- 2059509848
 ref_7.student_id4) as subq_1
        on ((1<>1))
      on (((1=1)) 
          or ((ref_6.xxxxxxxx is not NULL) 
            and ((1<>1))))
    inner join (select  
          ref_9.student_id2 as c0, 
          ref_9.student_id as c1, 
          ref_9.student_id2 as c2, 
          atan
-- 225232425
(
            null,
            null) as c3
        from 
          students as ref_8
            left join students as ref_9
            on (null >
-- 717637040
 (select xxxxxxxx from students3)
                  )
        where 81 %
-- 1522140470
 ref_8.student_id3) as subq_2
    on (null ||
-- 382839441
 ref_5.student_id4)
where subq_1.c1 =
-- 691276274
 VALUES
-- 1544183718
(
    subq_0.c6)