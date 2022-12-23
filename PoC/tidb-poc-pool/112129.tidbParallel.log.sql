select  
  ref_1.student_id as c0, 
  ref_1.student_id3 as c1, 
  ref_1.student_id as c2, 
  ref_1.student_id as c3, 
  subq_0.c3 as c4, 
  subq_0.c1 as c5, 
  case when subq_0.c1 <
-- 1395235128
 ref_1.student_id3 then case when EXISTS (
        select  
            ref_1.student_id3 as c0, 
            ref_3.ttt as c1, 
            ref_1.student_id as c2, 
            40 as c3, 
            ref_1.student_id as c4, 
            ref_1.student_id3 as c5, 
            ref_2.ttt as c6
          from 
            students3 as ref_2
              right join students3 as ref_3
              on (null >
-- 231602422
 (select ttt from students3)
                    )
          where ((ref_2.xxxxxxxx is not NULL) 
              and (ref_2.xxxxxxxx XOR
-- 1353436873
 (select xxxxxxxx from students3)
                  )) 
            or (ref_2.student_id4 %
-- 608413784
 subq_0.c0)) then ref_1.student_id3 else ref_1.student_id3 end
       else case when EXISTS (
        select  
            ref_1.student_id3 as c0, 
            ref_3.ttt as c1, 
            ref_1.student_id as c2, 
            40 as c3, 
            ref_1.student_id as c4, 
            ref_1.student_id3 as c5, 
            ref_2.ttt as c6
          from 
            students3 as ref_2
              right join students3 as ref_3
              on (null >
-- 231602422
 (select ttt from students3)
                    )
          where ((ref_2.xxxxxxxx is not NULL) 
              and (ref_2.xxxxxxxx XOR
-- 1353436873
 (select xxxxxxxx from students3)
                  )) 
            or (ref_2.student_id4 %
-- 608413784
 subq_0.c0)) then ref_1.student_id3 else ref_1.student_id3 end
       end
     as c6, 
  subq_0.c1 as c7, 
  ref_1.student_id as c8, 
  ref_1.student_id3 as c9, 
  54 as c10, 
  ref_1.student_id2 as c11, 
  case when subq_0.c4 /
-- 971899228
 subq_0.c0 then JSON_PRETTY
-- 1160475789
(
      subq_0.c1) else JSON_PRETTY
-- 1160475789
(
      subq_0.c1) end
     as c12, 
  subq_0.c4 as c13, 
  29 as c14, 
  subq_0.c1 as c15
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.ttt as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.student_id4 as c3, 
          ref_0.student_id4 as c4
        from 
          students3 as ref_0
        where ref_0.ttt <>
-- 619290071
 ref_0.student_id4) as subq_0
    right join students as ref_1
    on (17 ^
-- 553160358
 subq_0.c2)
where UUID_TO_BIN
-- 30874969
(
    VALUES
-- 291169347
(
      subq_0.c3),
    COS
-- 1155465115
(
      subq_0.c2)) AND
-- 150517567
 subq_0.c2