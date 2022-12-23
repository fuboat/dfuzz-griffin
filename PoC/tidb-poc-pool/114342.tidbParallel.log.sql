select  
  subq_0.c0 as c0, 
  subq_2.c0 as c1, 
  subq_1.c0 as c2, 
  subq_2.c0 as c3, 
  (select student_id from students)
     as c4, 
  coalesce(subq_2.c0,
    subq_0.c0) as c5, 
  (select ttt from students3)
     as c6
from 
  (select  
          ref_2.student_id3 as c0
        from 
          students3 as ref_0
            inner join students as ref_1
              inner join students as ref_2
                inner join students as ref_3
                on (ref_2.student_id3 is NULL)
              on (ref_1.student_id is NULL)
            on ((1=1))
        where (select ttt from students3)
             is NULL) as subq_0
    inner join (select  
            ref_5.student_id2 as c0, 
            ref_5.student_id as c1
          from 
            students as ref_4
                right join students as ref_5
                on ((1<>1))
              right join students3 as ref_6
              on (ref_6.xxxxxxxx <
-- 214552268
 ref_6.ttt)
          where (ref_6.xxxxxxxx %
-- 766991927
 ref_5.student_id2) 
            and ((((ref_6.xxxxxxxx |
-- 1477774827
 2) 
                  or ((((ref_6.xxxxxxxx <=
-- 565385717
 ref_5.student_id) 
                        or (ref_5.student_id3 XOR
-- 921677093
 ref_6.xxxxxxxx)) 
                      and (ref_6.xxxxxxxx MOD
-- 774973107
 ref_4.student_id2)) 
                    and ((1<>1)))) 
                or ((select student_id from students)
                     MOD
-- 412097364
 ref_6.ttt)) 
              or (ref_4.student_id2 <=
-- 2014387948
 ref_6.xxxxxxxx))) as subq_1
      left join (select  
            ref_10.student_id2 as c0
          from 
            students3 as ref_7
                left join students as ref_8
                  right join students as ref_9
                  on (ref_8.student_id = ref_9.student_id )
                on (ref_7.student_id4 = ref_8.student_id )
              left join students as ref_10
              on ((1=1))
          where ref_9.student_id3 is not NULL) as subq_2
      on (subq_1.c1 is not NULL)
    on ((select xxxxxxxx from students3)
           XOR
-- 984915613
 subq_1.c1)
where coalesce(case when VALUES
-- 2136415742
(
          subq_2.c0) XOR
-- 2077314238
 subq_0.c0 then case when subq_1.c0 &
-- 1234451739
 subq_1.c0 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         else case when subq_1.c0 &
-- 1234451739
 subq_1.c0 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         end
      ,
    case when subq_2.c0 <
-- 312580169
 subq_2.c0 then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ) <=
-- 1072058703
 coalesce((select xxxxxxxx from students3)
      ,
    case when (EXISTS (
          select  
              subq_0.c0 as c0
            from 
              students as ref_11
            where null /
-- 1495560961
 (select xxxxxxxx from students3)
                )) 
        and (EXISTS (
          select  
              subq_1.c0 as c0, 
              subq_0.c0 as c1, 
              ref_12.student_id3 as c2, 
              subq_1.c1 as c3, 
              31 as c4, 
              subq_1.c0 as c5
            from 
              students as ref_12
            where ref_12.student_id *
-- 1640002429
 (select xxxxxxxx from students3)
                )) then case when null <=
-- 1993184210
 null then null else null end
         else case when null <=
-- 1993184210
 null then null else null end
         end
      )