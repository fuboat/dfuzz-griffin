select  
  ref_6.student_id2 as c0, 
  (select ttt from students3)
     as c1, 
  subq_0.c0 as c2, 
  ref_1.ttt as c3, 
  coalesce(subq_0.c0,
    ref_0.student_id4) as c4, 
  case when ref_0.xxxxxxxx ||
-- 1500474762
 ref_1.xxxxxxxx then (select student_id from students)
       else (select student_id from students)
       end
     as c5, 
  TIMEDIFF
-- 1650076585
(
    case when ref_6.student_id2 &
-- 1411549676
 ref_1.xxxxxxxx then ref_0.student_id4 else ref_0.student_id4 end
      ,
    ref_0.ttt) as c6, 
  36 as c7, 
  subq_0.c0 as c8, 
  ref_5.student_id as c9, 
  subq_0.c0 as c10, 
  ref_4.student_id as c11, 
  ref_4.student_id2 as c12, 
  ref_1.student_id4 as c13, 
  ref_0.ttt as c14, 
  ref_1.ttt as c15, 
  ref_0.xxxxxxxx as c16, 
  ref_5.student_id3 as c17, 
  ref_4.student_id as c18, 
  ref_6.student_id3 as c19, 
  ref_6.student_id3 as c20, 
  ref_6.student_id as c21, 
  46 as c22, 
  subq_0.c1 as c23, 
  ref_1.ttt as c24
from 
  students3 as ref_0
    right join students3 as ref_1
        inner join (select  
                ref_3.student_id as c0, 
                87 as c1
              from 
                students as ref_2
                  inner join students as ref_3
                  on (ref_2.student_id2 ||
-- 409544918
 (select ttt from students3)
                        )
              where (select xxxxxxxx from students3)
                   MOD
-- 1265204346
 null) as subq_0
          inner join students as ref_4
          on (ref_4.student_id3 /
-- 1987231011
 null)
        on (ref_1.student_id4 = ref_4.student_id )
      right join students as ref_5
        inner join students as ref_6
        on ((ref_6.student_id2 &&
-- 2114738097
 ref_6.student_id) 
            and (ref_5.student_id *
-- 1760243555
 ref_6.student_id3))
      on (ref_1.ttt <>
-- 1776808933
 ref_1.ttt)
    on (ref_1.ttt *
-- 378409503
 ref_1.ttt)
where (VALUES
-- 1001271361
(
      ref_6.student_id2) XOR
-- 1376035217
 ref_1.xxxxxxxx) 
  and (ref_6.student_id2 XOR
-- 1930772757
 case when EXISTS (
        select  
            ref_8.xxxxxxxx as c0
          from 
            students as ref_7
              inner join students3 as ref_8
              on (((ref_0.student_id4 is not NULL) 
                    and (subq_0.c0 >=
-- 1277849958
 subq_0.c0)) 
                  or (ref_0.xxxxxxxx is NULL))
          where ref_1.xxxxxxxx MOD
-- 2137390358
 ref_7.student_id3) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
      )