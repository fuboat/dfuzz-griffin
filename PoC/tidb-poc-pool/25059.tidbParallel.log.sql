select  
  ref_6.student_id2 as c0, 
  ref_7.xxxxxxxx as c1, 
  case when ref_7.ttt |
-- 565744814
 ref_3.student_id4 then ref_6.student_id2 else ref_6.student_id2 end
     as c2, 
  left
-- 643235595
(
    case when ref_2.student_id4 is not NULL then case when subq_1.c3 <=
-- 545839767
 ref_7.xxxxxxxx then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
         else case when subq_1.c3 <=
-- 545839767
 ref_7.xxxxxxxx then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
         end
      ,
    ref_10.student_id) as c3, 
  nullif(ref_3.ttt,
    subq_0.c15) as c4, 
  subq_2.c17 as c5
from 
  students3 as ref_0
          right join students3 as ref_1
          on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
        inner join students3 as ref_2
        on ((((select xxxxxxxx from students3)
                   <>
-- 824569343
 null) 
              and ((1=1))) 
            or ((ref_2.xxxxxxxx %
-- 1676382650
 ref_2.student_id4) 
              and ((1<>1))))
      left join students3 as ref_3
        right join students as ref_4
          left join (select  
                ref_5.ttt as c0, 
                ref_5.student_id4 as c1, 
                ref_5.student_id4 as c2, 
                ref_5.student_id4 as c3, 
                ref_5.xxxxxxxx as c4, 
                ref_5.xxxxxxxx as c5, 
                ref_5.xxxxxxxx as c6, 
                ref_5.student_id4 as c7, 
                ref_5.xxxxxxxx as c8, 
                ref_5.student_id4 as c9, 
                ref_5.student_id4 as c10, 
                40 as c11, 
                ref_5.student_id4 as c12, 
                (select ttt from students3)
                   as c13, 
                49 as c14, 
                ref_5.ttt as c15
              from 
                students3 as ref_5
              where ref_5.student_id4 OR
-- 1809738985
 ref_5.xxxxxxxx) as subq_0
          on (subq_0.c13 *
-- 1643283209
 subq_0.c0)
        on (82 is not NULL)
      on (ref_3.xxxxxxxx >=
-- 1643088474
 subq_0.c4)
    inner join students as ref_6
          left join students3 as ref_7
              inner join students3 as ref_8
              on (((((ref_8.xxxxxxxx MOD
-- 105152916
 ref_7.student_id4) 
                        and (ref_8.ttt is not NULL)) 
                      or (((EXISTS (
                            select  
                                ref_9.xxxxxxxx as c0, 
                                ref_8.ttt as c1, 
                                ref_9.xxxxxxxx as c2, 
                                ref_9.student_id4 as c3, 
                                86 as c4, 
                                ref_9.ttt as c5, 
                                ref_7.student_id4 as c6, 
                                ref_7.student_id4 as c7
                              from 
                                students3 as ref_9
                              where (1<>1))) 
                          or ((1=1))) 
                        or (ref_7.ttt ^
-- 450624808
 null))) 
                    and (ref_8.ttt LIKE
-- 750737802
 ref_7.student_id4)) 
                  or ((1=1)))
            right join students as ref_10
            on (ref_10.student_id2 is NULL)
          on (ref_8.ttt <=
-- 312580169
 ref_10.student_id2)
        inner join (select  
              ref_11.student_id3 as c0, 
              ref_11.student_id as c1, 
              ref_11.student_id3 as c2, 
              ref_11.student_id as c3, 
              ref_11.student_id3 as c4
            from 
              students as ref_11
            where ref_11.student_id3 &&
-- 131784242
 (select ttt from students3)
                ) as subq_1
        on (ref_10.student_id2 is NULL)
      left join (select  
            ref_12.student_id4 as c0, 
            ref_12.xxxxxxxx as c1, 
            ref_12.xxxxxxxx as c2, 
            ref_12.student_id4 as c3, 
            ref_12.student_id4 as c4, 
            ref_12.student_id4 as c5, 
            ref_12.xxxxxxxx as c6, 
            ref_12.ttt as c7, 
            ref_12.student_id4 as c8, 
            ref_12.xxxxxxxx as c9, 
            ref_12.xxxxxxxx as c10, 
            ref_12.xxxxxxxx as c11, 
            ref_12.student_id4 as c12, 
            (select ttt from students3)
               as c13, 
            ref_12.xxxxxxxx as c14, 
            98 as c15, 
            ref_12.student_id4 as c16, 
            ref_12.xxxxxxxx as c17
          from 
            students3 as ref_12
          where ref_12.xxxxxxxx =
-- 681185764
 ref_12.student_id4) as subq_2
      on (ref_7.ttt = subq_2.c7 )
    on (subq_0.c14 ^
-- 254355975
 case when ref_7.ttt <>
-- 2014387948
 (select xxxxxxxx from students3)
               then subq_1.c3 else subq_1.c3 end
          )
where (VALUES
-- 134406340
(
      ref_1.xxxxxxxx) %
-- 1062490223
 subq_0.c13) 
  and ((subq_1.c3 |
-- 1113131143
 subq_2.c15) 
    and (ref_3.xxxxxxxx is not NULL))