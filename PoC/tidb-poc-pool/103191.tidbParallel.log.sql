select  
  subq_0.c1 as c0, 
  (select student_id2 from students)
     as c1, 
  subq_0.c1 as c2, 
  coalesce(subq_0.c3,
    (select student_id from students)
      ) as c3, 
  subq_0.c0 as c4, 
  subq_0.c2 as c5
from 
  (select  
        ref_2.student_id as c0, 
        (select student_id3 from students)
           as c1, 
        ref_2.student_id as c2, 
        ref_3.student_id4 as c3
      from 
        students as ref_0
                right join students as ref_1
                  right join students as ref_2
                  on (ref_2.student_id2 >
-- 2114937732
 ref_2.student_id2)
                on ((select xxxxxxxx from students3)
                       XOR
-- 1001089438
 (select xxxxxxxx from students3)
                      )
              inner join students3 as ref_3
                left join students3 as ref_4
                on (ref_4.student_id4 AND
-- 1448703729
 ref_4.xxxxxxxx)
              on ((1=1))
            inner join students3 as ref_5
            on (ref_4.student_id4 <
-- 1012502954
 ref_3.student_id4)
          inner join students as ref_6
            left join students as ref_7
            on ((ref_6.student_id2 %
-- 137806862
 null) 
                or (((EXISTS (
                      select  
                          31 as c0, 
                          ref_6.student_id as c1
                        from 
                          students as ref_8
                        where (select ttt from students3)
                             ^
-- 983631233
 null)) 
                    or (null ||
-- 629593614
 null)) 
                  or ((ref_6.student_id3 is not NULL) 
                    and (ref_6.student_id2 is not NULL))))
          on (ref_3.xxxxxxxx /
-- 2103318776
 ref_4.ttt)
      where ref_5.xxxxxxxx <
-- 740759355
 ref_5.ttt) as subq_0
where VALUES
-- 1001271361
(
    subq_0.c0) LIKE
-- 1812282134
 case when case when (select xxxxxxxx from students3)
             <
-- 1450573622
 subq_0.c2 then case when null >
-- 1635905385
 null then null else null end
           else case when null >
-- 1635905385
 null then null else null end
           end
         <>
-- 937370163
 subq_0.c1 then coalesce(round
-- 1395042484
(
        (select ttt from students3)
          ,
        case when EXISTS (
            select  
                ref_9.student_id2 as c0, 
                82 as c1
              from 
                students as ref_9
              where (1<>1)) then 88 else 88 end
          ),
      BIT_LENGTH
-- 1450099355
(
        null)) else coalesce(round
-- 1395042484
(
        (select ttt from students3)
          ,
        case when EXISTS (
            select  
                ref_9.student_id2 as c0, 
                82 as c1
              from 
                students as ref_9
              where (1<>1)) then 88 else 88 end
          ),
      BIT_LENGTH
-- 1450099355
(
        null)) end
    