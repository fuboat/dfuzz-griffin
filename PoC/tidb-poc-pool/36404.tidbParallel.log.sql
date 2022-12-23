select  
  subq_0.c4 as c0, 
  subq_0.c4 as c1, 
  subq_0.c9 as c2, 
  case when subq_0.c0 AND
-- 98520602
 BENCHMARK
-- 1681114922
(
        case when (1<>1) then (select ttt from students3)
             else (select ttt from students3)
             end
          ,
        subq_0.c1) then BENCHMARK
-- 1651419562
(
      subq_0.c9,
      coalesce((select ttt from students3)
          ,
        (select ttt from students3)
          )) else BENCHMARK
-- 1651419562
(
      subq_0.c9,
      coalesce((select ttt from students3)
          ,
        (select ttt from students3)
          )) end
     as c3, 
  subq_0.c0 as c4, 
  subq_0.c4 as c5, 
  subq_0.c4 as c6, 
  subq_0.c4 as c7, 
  subq_0.c2 as c8, 
  subq_0.c7 as c9, 
  subq_0.c5 as c10, 
  case when ((null *
-- 1824995261
 subq_0.c9) 
        and ((subq_0.c1 =
-- 1292242700
 (select student_id from students)
              ) 
          or (subq_0.c0 is NULL))) 
      and (subq_0.c0 is not NULL) then subq_0.c8 else subq_0.c8 end
     as c11, 
  nullif(subq_0.c1,
    subq_0.c2) as c12, 
  subq_0.c6 as c13, 
  subq_0.c2 as c14, 
  subq_0.c9 as c15, 
  nullif(subq_0.c0,
    subq_0.c6) as c16, 
  subq_0.c0 as c17, 
  subq_0.c3 as c18, 
  33 as c19, 
  subq_0.c6 as c20, 
  subq_0.c5 as c21, 
  subq_0.c2 as c22
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_6.xxxxxxxx as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_6.student_id4 as c3, 
        15 as c4, 
        ref_3.student_id4 as c5, 
        ref_7.student_id3 as c6, 
        58 as c7, 
        ref_0.student_id2 as c8, 
        88 as c9
      from 
        students as ref_0
              left join students3 as ref_1
                right join students as ref_2
                  inner join students3 as ref_3
                  on (ref_3.ttt &
-- 1279130564
 ref_3.xxxxxxxx)
                on ((1=1))
              on (((null &&
-- 1894254715
 ref_3.xxxxxxxx) 
                    or (ref_3.xxxxxxxx MOD
-- 2094520277
 null)) 
                  and ((1<>1)))
            right join students as ref_4
                left join students3 as ref_5
                on ((ref_5.student_id4 is NULL) 
                    or ((ref_4.student_id3 >
-- 2024673937
 ref_5.xxxxxxxx) 
                      or ((((((1=1)) 
                              or (ref_5.xxxxxxxx <>
-- 453222190
 null)) 
                            and ((1<>1))) 
                          and ((1=1))) 
                        and (ref_4.student_id2 is not NULL))))
              inner join students3 as ref_6
              on (ref_6.ttt <=
-- 2121222210
 ref_5.ttt)
            on (ref_5.ttt OR
-- 1129656473
 ref_6.xxxxxxxx)
          right join students as ref_7
          on (ref_0.student_id2 is NULL)
      where ((select student_id from students)
             &
-- 763949151
 ref_3.xxxxxxxx) 
        or (((1=1)) 
          and (EXISTS (
            select  
                ref_2.student_id2 as c0, 
                ref_5.xxxxxxxx as c1, 
                ref_1.xxxxxxxx as c2, 
                (select student_id2 from students)
                   as c3, 
                (select student_id3 from students)
                   as c4, 
                ref_6.student_id4 as c5, 
                ref_4.student_id as c6, 
                ref_1.student_id4 as c7, 
                ref_3.student_id4 as c8, 
                ref_4.student_id as c9, 
                ref_6.xxxxxxxx as c10, 
                ref_7.student_id2 as c11, 
                ref_2.student_id as c12, 
                ref_8.student_id2 as c13, 
                ref_2.student_id3 as c14, 
                ref_0.student_id2 as c15, 
                ref_0.student_id as c16, 
                ref_3.student_id4 as c17, 
                ref_4.student_id as c18, 
                ref_5.ttt as c19, 
                ref_4.student_id3 as c20, 
                ref_5.student_id4 as c21
              from 
                students as ref_8
              where null <>
-- 1342845040
 ref_6.ttt)))) as subq_0
where (select ttt from students3)
     !=
-- 1156144020
 JSON_QUOTE
-- 1474770928
(
    case when (select xxxxxxxx from students3)
           XOR
-- 374902204
 subq_0.c8 then subq_0.c1 else subq_0.c1 end
      )