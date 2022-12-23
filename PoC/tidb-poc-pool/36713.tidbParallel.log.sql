select  
  subq_1.c3 as c0, 
  subq_1.c2 as c1, 
  subq_1.c2 as c2, 
  (select student_id from students)
     as c3, 
  case when subq_1.c5 /
-- 1605908235
 null then subq_1.c1 else subq_1.c1 end
     as c4, 
  subq_1.c0 as c5, 
  subq_1.c3 as c6, 
  AES_DECRYPT
-- 1105816539
(
    CHAR_LENGTH
-- 1987519915
(
      case when subq_1.c4 XOR
-- 864101839
 subq_1.c6 then (select ttt from students3)
           else (select ttt from students3)
           end
        ),
    null) as c7, 
  subq_1.c4 as c8, 
  subq_1.c3 as c9, 
  subq_1.c1 as c10
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c18 as c1, 
        subq_0.c1 as c2, 
        subq_0.c10 as c3, 
        (select xxxxxxxx from students3)
           as c4, 
        subq_0.c20 as c5, 
        subq_0.c15 as c6, 
        subq_0.c11 as c7
      from 
        (select  
              ref_0.student_id3 as c0, 
              ref_0.student_id3 as c1, 
              ref_0.student_id as c2, 
              ref_1.student_id4 as c3, 
              (select xxxxxxxx from students3)
                 as c4, 
              ref_1.ttt as c5, 
              (select student_id3 from students)
                 as c6, 
              ref_0.student_id as c7, 
              ref_1.xxxxxxxx as c8, 
              ref_1.xxxxxxxx as c9, 
              ref_0.student_id as c10, 
              ref_1.student_id4 as c11, 
              ref_1.ttt as c12, 
              ref_1.student_id4 as c13, 
              ref_1.xxxxxxxx as c14, 
              ref_0.student_id as c15, 
              ref_0.student_id3 as c16, 
              ref_1.student_id4 as c17, 
              ref_1.student_id4 as c18, 
              ref_1.student_id4 as c19, 
              ref_0.student_id2 as c20
            from 
              students as ref_0
                right join students3 as ref_1
                on (ref_1.xxxxxxxx AND
-- 1583571043
 ref_1.ttt)
            where ref_1.xxxxxxxx LIKE
-- 733053144
 null) as subq_0
      where EXISTS (
        select distinct 
            subq_0.c9 as c0
          from 
            students3 as ref_2
          where subq_0.c9 *
-- 2142757034
 subq_0.c5)) as subq_1
where (VALUES
-- 2070199088
(
      subq_1.c5) >
-- 882160379
 CHARACTER_LENGTH
-- 1589513899
(
      case when subq_1.c0 is NULL then (select ttt from students3)
           else (select ttt from students3)
           end
        )) 
  and (case when subq_1.c5 <>
-- 1856669179
 subq_1.c4 then subq_1.c4 else subq_1.c4 end
       AND
-- 1583571043
 UUID_TO_BIN
-- 2050211136
(
      subq_1.c1,
      subq_1.c5))