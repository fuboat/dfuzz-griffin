select  
  subq_1.c8 as c0, 
  case when (1<>1) then 90 else 90 end
     as c1, 
  subq_1.c9 as c2, 
  subq_1.c4 as c3, 
  subq_0.c1 as c4, 
  subq_0.c2 as c5, 
  subq_0.c1 as c6, 
  subq_0.c2 as c7, 
  case when (select ttt from students3)
         AND
-- 1070196444
 subq_1.c1 then subq_1.c9 else subq_1.c9 end
     as c8, 
  MOD
-- 425888611
(
    null,
    subq_1.c7) as c9, 
  subq_0.c2 as c10, 
  subq_0.c2 as c11, 
  subq_1.c3 as c12, 
  subq_1.c6 as c13, 
  SIN
-- 113591845
(
    subq_1.c1) as c14, 
  subq_1.c3 as c15, 
  subq_0.c1 as c16, 
  case when (select ttt from students3)
         >
-- 1883016110
 subq_0.c0 then subq_1.c4 else subq_1.c4 end
     as c17
from 
  (select  
          ref_1.xxxxxxxx as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.xxxxxxxx as c2
        from 
          students3 as ref_0
            inner join students3 as ref_1
            on (ref_0.ttt = ref_1.ttt )
        where ref_1.ttt /
-- 1351426360
 ref_1.student_id4) as subq_0
    left join (select  
          ref_3.student_id as c0, 
          ref_2.xxxxxxxx as c1, 
          ref_3.student_id2 as c2, 
          (select student_id4 from students3)
             as c3, 
          ref_3.student_id2 as c4, 
          98 as c5, 
          ref_3.student_id2 as c6, 
          ref_3.student_id2 as c7, 
          ref_3.student_id as c8, 
          ref_3.student_id2 as c9
        from 
          students3 as ref_2
            left join students as ref_3
            on (ref_2.student_id4 = ref_3.student_id )
        where ref_3.student_id3 ^
-- 1353968635
 ref_2.ttt) as subq_1
    on (subq_0.c0 = subq_1.c1 )
where case when subq_0.c1 is not NULL then subq_1.c1 else subq_1.c1 end
     =
-- 130901632
 JSON_QUOTE
-- 1518962500
(
    case when subq_1.c0 /
-- 1148830593
 subq_1.c2 then subq_1.c1 else subq_1.c1 end
      )