WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    case when subq_0.c4 is not NULL then subq_0.c4 else subq_0.c4 end
       as c1, 
    subq_0.c3 as c2, 
    subq_0.c2 as c3
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id as c0
                from 
                  students as ref_1
                where ref_0.student_id LIKE
-- 1350490027
 (select student_id from students)
                    ) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4
        from 
          students as ref_0
        where (ref_0.student_id ==
-- 596516649
 (select student_id from students)
              ) 
          and (ref_0.student_id <
-- 1957747793
 ref_0.student_id)) as subq_0
  where (subq_0.c3 !=
-- 1804289383
 subq_0.c0) 
    or ((subq_0.c1 LIKE
-- 783368690
 subq_0.c2) 
      and (subq_0.c0 MOD
-- 1967513926
 case when subq_0.c3 >=
-- 1025202362
 subq_0.c0 then subq_0.c3 else subq_0.c3 end
          )))
select  
    ref_2.student_id2 as c0, 
    ref_3.student_id as c1, 
    ref_5.c3 as c2
  from 
    students as ref_2
            right join students as ref_3
            on ((ref_3.student_id <
-- 1957747793
 ref_3.student_id) 
                or ((1=1)))
          inner join students as ref_4
              left join jennifer_0 as ref_5
                inner join students as ref_6
                on ((ref_5.c1 LIKE
-- 2044897763
 ref_5.c3) 
                    and ((ref_5.c2 MOD
-- 1967513926
 ref_6.student_id) 
                      and (ref_6.student_id2 is NULL)))
              on (((1=1)) 
                  or (ref_4.student_id2 LIKE
-- 1102520059
 ref_5.c2))
            inner join students as ref_7
            on (ref_5.c2 !=
-- 1804289383
 ref_7.student_id)
          on ((ref_4.student_id =
-- 1649760492
 ref_6.student_id) 
              or (ref_7.student_id is not NULL))
        inner join jennifer_0 as ref_8
        on (ref_2.student_id <
-- 1957747793
 ref_3.student_id)
      inner join (select  
            ref_9.student_id2 as c0, 
            ref_9.student_id as c1
          from 
            students as ref_9
              right join students as ref_10
              on (ref_9.student_id >
-- 1189641421
 ref_10.student_id)
          where ((ref_10.student_id2 is NULL) 
              and (ref_9.student_id MOD
-- 1967513926
 ref_10.student_id)) 
            and (ref_9.student_id <
-- 1957747793
 cast(null as DOUBLE))) as subq_1
      on (ref_7.student_id ==
-- 596516649
 ref_4.student_id)
  where (ref_5.c2 >
-- 1189641421
 cast(nullif(ref_2.student_id,
        ref_5.c2) as DOUBLE)) 
    and (subq_1.c1 is NULL)
