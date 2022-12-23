select  
  subq_1.c0 as c0, 
  subq_0.c3 as c1, 
  FIND_IN_SET
-- 625587495
(
    null,
    subq_1.c0) as c2, 
  subq_1.c1 as c3, 
  subq_1.c2 as c4, 
  (select student_id4 from students3)
     as c5, 
  case when subq_1.c2 is NULL then subq_1.c2 else subq_1.c2 end
     as c6, 
  nullif(42,
    subq_1.c1) as c7
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_1.xxxxxxxx as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_1.student_id4 as c3, 
          ref_0.xxxxxxxx as c4
        from 
          students3 as ref_0
            left join students3 as ref_1
            on (ref_0.ttt LIKE
-- 66102252
 ref_0.ttt)
        where ref_0.ttt is NULL) as subq_0
    right join (select  
          (select student_id3 from students)
             as c0, 
          100 as c1, 
          90 as c2
        from 
          students3 as ref_2
                left join students as ref_3
                  inner join students3 as ref_4
                  on (ref_4.xxxxxxxx <
-- 195197077
 ref_4.ttt)
                on (ref_2.xxxxxxxx = ref_4.xxxxxxxx )
              right join students as ref_5
              on ((ref_5.student_id3 is NULL) 
                  and (ref_2.ttt &&
-- 583752421
 ref_2.ttt))
            left join students3 as ref_6
              inner join students as ref_7
              on ((1<>1))
            on (ref_6.xxxxxxxx <
-- 1990268425
 ref_6.xxxxxxxx)
        where (81 &&
-- 1103762797
 ref_3.student_id2) 
          and (((ref_5.student_id3 >
-- 1995038466
 ref_2.xxxxxxxx) 
              and ((select ttt from students3)
                   is not NULL)) 
            and (EXISTS (
              select  
                  (select student_id from students)
                     as c0, 
                  60 as c1
                from 
                  students3 as ref_8
                where (ref_4.student_id4 %
-- 331053297
 ref_6.ttt) 
                  or (ref_2.xxxxxxxx &&
-- 1867299815
 ref_8.xxxxxxxx))))) as subq_1
    on (62 is NULL)
where ((((select student_id from students)
           ^
-- 1997343155
 subq_1.c2) 
      or ((1=1))) 
    and (null OR
-- 1221117890
 subq_0.c4)) 
  or (case when ((select ttt from students3)
             &
-- 1756996798
 (select ttt from students3)
            ) 
        or ((subq_0.c4 =
-- 535556805
 (select ttt from students3)
              ) 
          and (null !=
-- 1023421465
 subq_0.c2)) then (select ttt from students3)
         else (select ttt from students3)
         end
       &&
-- 1123914005
 VALUES
-- 806465268
(
      subq_0.c3))