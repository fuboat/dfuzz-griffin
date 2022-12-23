select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  93 as c2, 
  subq_0.c0 as c3, 
  (select xxxxxxxx from students3)
     as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8
from 
  (select  
        ref_2.student_id as c0, 
        ref_0.student_id as c1
      from 
        students as ref_0
            right join students3 as ref_1
              inner join students as ref_2
              on (ref_2.student_id2 LIKE
-- 1812282134
 (select ttt from students3)
                    )
            on (ref_1.ttt <>
-- 7684930
 ref_2.student_id3)
          left join students as ref_3
              left join students3 as ref_4
              on (ref_4.student_id4 *
-- 1631518149
 ref_4.ttt)
            right join students as ref_5
            on (ref_4.ttt <
-- 165344818
 ref_4.ttt)
          on (ref_2.student_id3 = ref_4.student_id4 )
      where ref_5.student_id2 =
-- 1756915667
 case when ref_3.student_id2 >
-- 2114937732
 ref_4.xxxxxxxx then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ) as subq_0
where null MOD
-- 733053144
 case when subq_0.c0 *
-- 1760243555
 VALUES
-- 1261227241
(
        subq_0.c1) then case when coalesce(null,
          nullif((select xxxxxxxx from students3)
              ,
            null)) ^
-- 1210359231
 19 then case when subq_0.c1 is not NULL then case when EXISTS (
            select  
                subq_0.c1 as c0, 
                ref_7.student_id as c1, 
                subq_0.c0 as c2, 
                subq_0.c1 as c3, 
                ref_7.student_id2 as c4
              from 
                students3 as ref_6
                  left join students as ref_7
                  on (null <>
-- 937370163
 ref_6.xxxxxxxx)
              where (1<>1)) then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when EXISTS (
            select  
                subq_0.c1 as c0, 
                ref_7.student_id as c1, 
                subq_0.c0 as c2, 
                subq_0.c1 as c3, 
                ref_7.student_id2 as c4
              from 
                students3 as ref_6
                  left join students as ref_7
                  on (null <>
-- 937370163
 ref_6.xxxxxxxx)
              where (1<>1)) then (select ttt from students3)
             else (select ttt from students3)
             end
           end
         else case when subq_0.c1 is not NULL then case when EXISTS (
            select  
                subq_0.c1 as c0, 
                ref_7.student_id as c1, 
                subq_0.c0 as c2, 
                subq_0.c1 as c3, 
                ref_7.student_id2 as c4
              from 
                students3 as ref_6
                  left join students as ref_7
                  on (null <>
-- 937370163
 ref_6.xxxxxxxx)
              where (1<>1)) then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when EXISTS (
            select  
                subq_0.c1 as c0, 
                ref_7.student_id as c1, 
                subq_0.c0 as c2, 
                subq_0.c1 as c3, 
                ref_7.student_id2 as c4
              from 
                students3 as ref_6
                  left join students as ref_7
                  on (null <>
-- 937370163
 ref_6.xxxxxxxx)
              where (1<>1)) then (select ttt from students3)
             else (select ttt from students3)
             end
           end
         end
       else case when coalesce(null,
          nullif((select xxxxxxxx from students3)
              ,
            null)) ^
-- 1210359231
 19 then case when subq_0.c1 is not NULL then case when EXISTS (
            select  
                subq_0.c1 as c0, 
                ref_7.student_id as c1, 
                subq_0.c0 as c2, 
                subq_0.c1 as c3, 
                ref_7.student_id2 as c4
              from 
                students3 as ref_6
                  left join students as ref_7
                  on (null <>
-- 937370163
 ref_6.xxxxxxxx)
              where (1<>1)) then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when EXISTS (
            select  
                subq_0.c1 as c0, 
                ref_7.student_id as c1, 
                subq_0.c0 as c2, 
                subq_0.c1 as c3, 
                ref_7.student_id2 as c4
              from 
                students3 as ref_6
                  left join students as ref_7
                  on (null <>
-- 937370163
 ref_6.xxxxxxxx)
              where (1<>1)) then (select ttt from students3)
             else (select ttt from students3)
             end
           end
         else case when subq_0.c1 is not NULL then case when EXISTS (
            select  
                subq_0.c1 as c0, 
                ref_7.student_id as c1, 
                subq_0.c0 as c2, 
                subq_0.c1 as c3, 
                ref_7.student_id2 as c4
              from 
                students3 as ref_6
                  left join students as ref_7
                  on (null <>
-- 937370163
 ref_6.xxxxxxxx)
              where (1<>1)) then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when EXISTS (
            select  
                subq_0.c1 as c0, 
                ref_7.student_id as c1, 
                subq_0.c0 as c2, 
                subq_0.c1 as c3, 
                ref_7.student_id2 as c4
              from 
                students3 as ref_6
                  left join students as ref_7
                  on (null <>
-- 937370163
 ref_6.xxxxxxxx)
              where (1<>1)) then (select ttt from students3)
             else (select ttt from students3)
             end
           end
         end
       end
    