select  
  ref_3.student_id as c0, 
  case when (subq_0.c0 is NULL) 
      or (null <
-- 764308144
 50) then nullif(ref_3.student_id2,
      ref_3.student_id3) else nullif(ref_3.student_id2,
      ref_3.student_id3) end
     as c1, 
  subq_0.c2 as c2, 
  ref_3.student_id as c3, 
  subq_0.c6 as c4, 
  subq_1.c1 as c5, 
  22 as c6, 
  subq_0.c4 as c7, 
  ref_3.student_id as c8, 
  char_length
-- 2084886267
(
    38) as c9, 
  (select student_id3 from students)
     as c10, 
  case when (1=1) then case when (1=1) then subq_0.c1 else subq_0.c1 end
       else case when (1=1) then subq_0.c1 else subq_0.c1 end
       end
     as c11, 
  case when subq_0.c9 is not NULL then subq_0.c8 else subq_0.c8 end
     as c12, 
  ELT
-- 536981430
(
    subq_0.c3,
    subq_0.c3) as c13, 
  nullif(subq_0.c4,
    subq_0.c5) as c14, 
  (select student_id3 from students)
     as c15, 
  ref_3.student_id3 as c16, 
  33 as c17, 
  ref_3.student_id2 as c18, 
  subq_0.c8 as c19, 
  ref_3.student_id as c20, 
  LOCATE
-- 123235782
(
    (select xxxxxxxx from students3)
      ,
    subq_0.c1) as c21, 
  subq_0.c6 as c22, 
  subq_0.c6 as c23
from 
  (select  
            ref_2.student_id3 as c0, 
            ref_1.student_id2 as c1, 
            ref_2.student_id3 as c2, 
            (select ttt from students3)
               as c3, 
            ref_0.student_id as c4, 
            ref_0.student_id as c5, 
            ref_0.student_id as c6, 
            ref_0.student_id2 as c7, 
            ref_0.student_id as c8, 
            ref_2.student_id3 as c9
          from 
            students as ref_0
              inner join students as ref_1
                inner join students as ref_2
                on (null |
-- 1348421476
 null)
              on (ref_0.student_id3 = ref_2.student_id )
          where 39 &
-- 388876831
 (select ttt from students3)
              ) as subq_0
      left join students as ref_3
      on (ref_3.student_id3 !=
-- 428667105
 subq_0.c0)
    right join (select  
          ref_4.student_id4 as c0, 
          ref_5.student_id3 as c1, 
          ref_6.student_id4 as c2, 
          nullif(ref_4.student_id4,
            ref_6.student_id4) as c3, 
          ref_5.student_id2 as c4, 
          ref_4.ttt as c5
        from 
          students3 as ref_4
              right join students as ref_5
              on ((1=1))
            inner join students3 as ref_6
            on (ref_4.xxxxxxxx = ref_6.xxxxxxxx )
        where ref_5.student_id3 is NULL) as subq_1
    on (null <
-- 1910528474
 VALUES
-- 508006438
(
          subq_1.c5))
where (subq_1.c4 =
-- 778451002
 ref_3.student_id3) 
  or (coalesce((select xxxxxxxx from students3)
        ,
      VALUES
-- 269249523
(
        subq_0.c8)) >
-- 464395013
 (select xxxxxxxx from students3)
      )