select  
  subq_1.c1 as c0, 
  subq_1.c1 as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3, 
  cast(nullif(subq_1.c0,
    subq_1.c1) as TEXT) as c4, 
  case when ((select student_id from students)
           >=
-- 1350490027
 case when (select student_id from students)
               <
-- 424238335
 (select student_id4 from students3)
               then 51 else 51 end
          ) 
      and (48 LIKE
-- 783368690
 80) then case when (select student_id4 from students3)
           !=
-- 1804289383
 case when subq_1.c1 LIKE
-- 2044897763
 (select student_id from students)
               then 52 else 52 end
           then subq_1.c0 else subq_1.c0 end
       else case when (select student_id4 from students3)
           !=
-- 1804289383
 case when subq_1.c1 LIKE
-- 2044897763
 (select student_id from students)
               then 52 else 52 end
           then subq_1.c0 else subq_1.c0 end
       end
     as c5, 
  cast(coalesce(subq_1.c1,
    CONCAT
-- 356426808
(
      cast(subq_1.c1 as TEXT),
      cast(subq_1.c1 as TEXT))) as TEXT) as c6, 
  subq_1.c1 as c7, 
  subq_1.c0 as c8, 
  case when (45 MOD
-- 1365180540
 83) 
      or (EXISTS (
        select  
            subq_1.c1 as c0, 
            subq_1.c1 as c1, 
            subq_1.c1 as c2, 
            ref_4.student_id4 as c3, 
            ref_4.student_id4 as c4, 
            subq_1.c1 as c5, 
            subq_1.c0 as c6, 
            39 as c7, 
            ref_3.student_id as c8, 
            ref_3.student_id3 as c9, 
            subq_1.c1 as c10
          from 
            students as ref_3
              left join students3 as ref_4
              on (ref_3.student_id2 >=
-- 1350490027
 ref_3.student_id)
          where ref_3.student_id <
-- 424238335
 ref_3.student_id3)) then (select student_id3 from students)
       else (select student_id3 from students)
       end
     as c9, 
  subq_1.c0 as c10, 
  subq_1.c1 as c11
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c0 as c1
      from 
        (select  
              ref_1.xxxxxxxx as c0
            from 
              students as ref_0
                inner join students3 as ref_1
                on ((1<>1))
            where ((EXISTS (
                  select  
                      ref_2.student_id2 as c0, 
                      ref_2.student_id as c1, 
                      ref_1.xxxxxxxx as c2
                    from 
                      students as ref_2
                    where (1=1))) 
                or (ref_0.student_id2 LIKE
-- 1102520059
 ref_1.xxxxxxxx)) 
              and (ref_0.student_id3 is NULL)) as subq_0
      where (select student_id4 from students3)
           <>
-- 1649760492
 37) as subq_1
where EXISTS (
  select  
      ref_9.student_id3 as c0
    from 
      students as ref_5
        right join students3 as ref_6
              inner join students as ref_7
                left join students as ref_8
                on (ref_7.student_id3 <=
-- 719885386
 (select student_id4 from students3)
                      )
              on (ref_6.student_id4 = ref_8.student_id )
            inner join students as ref_9
            on ((ref_9.student_id LIKE
-- 1102520059
 subq_1.c0) 
                and ((1<>1)))
          right join students as ref_10
          on (ref_8.student_id = ref_10.student_id )
        on (ref_5.student_id = ref_6.student_id4 )
    where ref_7.student_id3 =
-- 596516649
 (select student_id4 from students3)
        )