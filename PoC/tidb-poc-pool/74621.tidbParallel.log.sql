select  
  coalesce(subq_1.c7,
    subq_1.c4) as c0, 
  case when ((1=1)) 
      or (subq_0.c2 is not NULL) then subq_1.c2 else subq_1.c2 end
     as c1, 
  subq_1.c7 as c2, 
  subq_0.c0 as c3, 
  subq_1.c0 as c4, 
  subq_0.c1 as c5, 
  subq_1.c8 as c6, 
  subq_1.c7 as c7, 
  case when case when (EXISTS (
            select  
                subq_0.c2 as c0, 
                ref_6.student_id4 as c1, 
                ref_6.xxxxxxxx as c2, 
                subq_1.c3 as c3, 
                ref_6.ttt as c4, 
                49 as c5, 
                subq_0.c3 as c6, 
                ref_6.student_id4 as c7, 
                ref_6.ttt as c8, 
                (select student_id from students)
                   as c9, 
                subq_1.c3 as c10
              from 
                students3 as ref_6
              where (1=1))) 
          and ((select ttt from students3)
               >
-- 446340713
 null) then null else null end
         OR
-- 885799631
 (select ttt from students3)
         then subq_0.c0 else subq_0.c0 end
     as c8, 
  subq_0.c2 as c9, 
  TIME_FORMAT
-- 1225708428
(
    subq_1.c1,
    INET_NTOA
-- 442482781
(
      null)) as c10, 
  (select student_id from students)
     as c11, 
  ASIN
-- 632651476
(
    (select student_id from students)
      ) as c12, 
  subq_1.c1 as c13, 
  subq_1.c3 as c14, 
  subq_1.c4 as c15, 
  subq_0.c2 as c16, 
  subq_1.c4 as c17, 
  subq_0.c2 as c18, 
  nullif(subq_1.c7,
    subq_1.c8) as c19, 
  subq_0.c3 as c20, 
  case when subq_0.c1 is NULL then subq_0.c0 else subq_0.c0 end
     as c21, 
  (select student_id from students)
     as c22, 
  (select xxxxxxxx from students3)
     as c23
from 
  (select  
          ref_4.student_id2 as c0, 
          ref_3.student_id3 as c1, 
          ref_3.student_id2 as c2, 
          ref_3.student_id as c3
        from 
          students as ref_0
                inner join students3 as ref_1
                on (ref_1.student_id4 is not NULL)
              right join students3 as ref_2
                inner join students as ref_3
                on (ref_2.student_id4 = ref_3.student_id )
              on ((((ref_2.xxxxxxxx AND
-- 655858699
 ref_1.ttt) 
                      or ((1<>1))) 
                    and (ref_3.student_id2 is not NULL)) 
                  and ((1=1)))
            right join students as ref_4
            on (ref_2.student_id4 = ref_4.student_id )
        where ref_0.student_id3 >=
-- 1781999754
 ref_2.xxxxxxxx) as subq_0
    right join (select  
          ref_5.xxxxxxxx as c0, 
          ref_5.xxxxxxxx as c1, 
          8 as c2, 
          ref_5.xxxxxxxx as c3, 
          ref_5.student_id4 as c4, 
          ref_5.xxxxxxxx as c5, 
          (select xxxxxxxx from students3)
             as c6, 
          ref_5.student_id4 as c7, 
          (select student_id3 from students)
             as c8
        from 
          students3 as ref_5
        where (1=1)) as subq_1
    on ((select ttt from students3)
           ||
-- 74552805
 case when (select ttt from students3)
               AND
-- 552910253
 (select ttt from students3)
               then POWER
-- 1645803002
(
            subq_1.c6,
            null) else POWER
-- 1645803002
(
            subq_1.c6,
            null) end
          )
where (MD5
-- 1087638368
(
      subq_1.c8) =
-- 476667372
 case when (NULLIF
-- 372758355
(
            null,
            (select ttt from students3)
              ) XOR
-- 1647149314
 case when subq_1.c7 OR
-- 1748806355
 subq_1.c7 then (select ttt from students3)
               else (select ttt from students3)
               end
            ) 
        or (subq_0.c3 is NULL) then json_object
-- 734948415
(
        subq_1.c3,
        VALUES
-- 311524657
(
          subq_1.c8)) else json_object
-- 734948415
(
        subq_1.c3,
        VALUES
-- 311524657
(
          subq_1.c8)) end
      ) 
  and (DEGREES
-- 1244453596
(
      subq_1.c1) &
-- 855636226
 null)