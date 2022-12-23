select  
  subq_0.c12 as c0, 
  left
-- 966156006
(
    subq_0.c10,
    subq_0.c2) as c1, 
  subq_0.c12 as c2, 
  subq_0.c8 as c3, 
  case when EXISTS (
      select  
          ref_4.xxxxxxxx as c0, 
          subq_0.c1 as c1, 
          subq_0.c8 as c2
        from 
          students3 as ref_4
            left join students as ref_5
            on (ref_4.student_id4 = ref_5.student_id )
        where (subq_0.c6 is NULL) 
          or (ref_5.student_id2 is not NULL)) then subq_0.c1 else subq_0.c1 end
     as c4, 
  subq_0.c9 as c5, 
  subq_0.c2 as c6, 
  subq_0.c6 as c7, 
  43 as c8
from 
  (select  
        ref_0.student_id as c0, 
        VALUES
-- 1960985290
(
          ref_3.xxxxxxxx) as c1, 
        ref_1.student_id3 as c2, 
        ref_2.ttt as c3, 
        ref_2.xxxxxxxx as c4, 
        64 as c5, 
        ref_2.xxxxxxxx as c6, 
        ref_0.student_id2 as c7, 
        ref_1.student_id as c8, 
        ref_1.student_id2 as c9, 
        ref_0.student_id as c10, 
        ref_2.ttt as c11, 
        ref_2.student_id4 as c12
      from 
        students as ref_0
          left join students as ref_1
            left join students3 as ref_2
              inner join students3 as ref_3
              on (ref_2.ttt <>
-- 241769484
 ref_3.ttt)
            on (83 is NULL)
          on (ref_1.student_id2 is NULL)
      where (ref_3.ttt is not NULL) 
        or (ref_1.student_id3 is NULL)) as subq_0
where case when ((case when subq_0.c4 %
-- 1199709539
 (select student_id from students)
                 then subq_0.c6 else subq_0.c6 end
             XOR
-- 404765852
 subq_0.c1) 
        or ((subq_0.c11 <=
-- 1308330959
 subq_0.c3) 
          and ((select ttt from students3)
               >=
-- 605419535
 subq_0.c0))) 
      and (case when subq_0.c3 >=
-- 418775270
 subq_0.c4 then subq_0.c6 else subq_0.c6 end
           <=
-- 1456549611
 subq_0.c6) then case when (subq_0.c4 <=
-- 1239485307
 subq_0.c9) 
        or (subq_0.c0 ^
-- 638610391
 subq_0.c8) then subq_0.c6 else subq_0.c6 end
       else case when (subq_0.c4 <=
-- 1239485307
 subq_0.c9) 
        or (subq_0.c0 ^
-- 638610391
 subq_0.c8) then subq_0.c6 else subq_0.c6 end
       end
     <=
-- 1239485307
 subq_0.c7