select  
  ref_4.student_id as c0
from 
  students3 as ref_0
    left join (select  
              ref_1.student_id4 as c0, 
              ref_1.student_id4 as c1, 
              ref_1.ttt as c2, 
              ref_1.ttt as c3, 
              ref_1.ttt as c4, 
              ref_1.student_id4 as c5, 
              ref_1.ttt as c6, 
              ref_1.student_id4 as c7, 
              ref_1.xxxxxxxx as c8, 
              ref_1.student_id4 as c9, 
              ref_1.ttt as c10
            from 
              students3 as ref_1
            where ref_1.student_id4 =
-- 846811127
 null) as subq_0
        right join students3 as ref_2
            left join students3 as ref_3
            on ((null AND
-- 1387036159
 ref_2.xxxxxxxx) 
                and ((1=1)))
          inner join students as ref_4
          on (ref_3.xxxxxxxx >=
-- 767066249
 ref_4.student_id3)
        on (subq_0.c10 <>
-- 1850952926
 ref_2.xxxxxxxx)
      inner join (select  
            (select ttt from students3)
               as c0, 
            ref_9.student_id4 as c1, 
            ref_5.student_id3 as c2, 
            ref_6.student_id3 as c3, 
            (select xxxxxxxx from students3)
               as c4, 
            ref_9.student_id4 as c5, 
            ref_8.ttt as c6, 
            ref_5.student_id2 as c7, 
            ref_6.student_id as c8, 
            ref_9.student_id4 as c9, 
            ref_5.student_id as c10
          from 
            students as ref_5
              inner join students as ref_6
                  inner join students3 as ref_7
                  on (ref_6.student_id3 = ref_7.student_id4 )
                inner join students3 as ref_8
                  inner join students3 as ref_9
                  on (((1=1)) 
                      or ((ref_9.ttt =
-- 1070575321
 ref_9.ttt) 
                        and (ref_8.student_id4 <>
-- 1856669179
 (select xxxxxxxx from students3)
                            )))
                on (((1<>1)) 
                    and ((ref_7.xxxxxxxx ^
-- 333582338
 ref_6.student_id) 
                      or (ref_6.student_id2 |
-- 345367818
 ref_6.student_id)))
              on ((select ttt from students3)
                     is NULL)
          where (ref_8.ttt |
-- 358984857
 ref_9.xxxxxxxx) 
            and (ref_9.ttt MOD
-- 1184214677
 ref_9.xxxxxxxx)) as subq_1
      on (55 <
-- 740759355
 subq_1.c4)
    on (subq_1.c4 <
-- 889023311
 ref_2.xxxxxxxx)
where JSON_UNQUOTE
-- 831083598
(
    case when subq_1.c6 /
-- 653468858
 (select xxxxxxxx from students3)
           then subq_1.c4 else subq_1.c4 end
      ) =
-- 1797073940
 ref_0.xxxxxxxx