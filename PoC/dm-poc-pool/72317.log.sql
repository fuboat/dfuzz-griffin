WITH 
jennifer_0 AS (select  
    subq_0.c4 as c0, 
    (select student_id2 from students)
       as c1, 
    subq_0.c5 as c2, 
    subq_0.c2 as c3, 
    subq_0.c3 as c4, 
    subq_0.c1 as c5, 
    subq_0.c5 as c6, 
    subq_0.c2 as c7, 
    RTRIM
-- 1723250839
(
      cast(cast(null as TEXT) as TEXT),
      cast(subq_0.c3 as DOUBLE)) as c8
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_2.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3, 
          8 as c4, 
          case when (EXISTS (
                select  
                    36 as c0, 
                    ref_0.student_id2 as c1, 
                    ref_1.student_id as c2, 
                    ref_0.student_id2 as c3, 
                    (select student_id from students)
                       as c4, 
                    39 as c5
                  from 
                    students as ref_3
                  where ref_0.student_id LIKE
-- 269436105
 ref_2.student_id)) 
              or (ref_1.student_id2 LIKE
-- 739208291
 ref_2.student_id) then ref_1.student_id else ref_1.student_id end
             as c5, 
          (select student_id2 from students)
             as c6
        from 
          students as ref_0
              left join students as ref_1
              on (ref_1.student_id =
-- 777766506
 ref_0.student_id)
            right join students as ref_2
            on (ref_0.student_id2 LIKE
-- 739208291
 ref_0.student_id)
        where (ref_0.student_id2 is NULL) 
          and (ref_2.student_id2 LIKE
-- 739208291
 ref_0.student_id)) as subq_0
  where ((subq_0.c5 >
-- 1518654001
 subq_0.c5) 
      or (subq_0.c1 >
-- 1518654001
 subq_0.c1)) 
    or (case when (subq_0.c2 >=
-- 889728184
 subq_0.c1) 
          or (subq_0.c1 is NULL) then subq_0.c5 else subq_0.c5 end
         ==
-- 1888325480
 subq_0.c5))
select  
    subq_1.c5 as c0
  from 
    (select  
          ref_4.student_id as c0, 
          ref_6.c5 as c1, 
          (select student_id from students)
             as c2, 
          (select student_id from students)
             as c3, 
          ref_4.student_id as c4, 
          ref_5.c0 as c5, 
          ref_6.c8 as c6
        from 
          students as ref_4
              inner join jennifer_0 as ref_5
              on ((1<>1))
            inner join jennifer_0 as ref_6
            on (EXISTS (
                select  
                    ref_7.student_id2 as c0, 
                    ref_7.student_id2 as c1, 
                    ref_5.c2 as c2, 
                    ref_6.c1 as c3, 
                    ref_4.student_id as c4, 
                    (select student_id2 from students)
                       as c5
                  from 
                    students as ref_7
                  where ref_6.c2 >
-- 1518654001
 ref_5.c6))
        where ref_5.c4 is not NULL) as subq_1
  where ((subq_1.c1 <
-- 248020139
 (select student_id from students)
          ) 
      and (((subq_1.c1 is NULL) 
          or (subq_1.c3 >
-- 1518654001
 subq_1.c4)) 
        or ((subq_1.c1 ==
-- 1888325480
 subq_1.c3) 
          or ((subq_1.c4 is not NULL) 
            or (((1=1)) 
              and ((1<>1))))))) 
    and (EXISTS (
      select  
          subq_1.c0 as c0, 
          subq_1.c0 as c1, 
          (select student_id from students)
             as c2, 
          (select student_id from students)
             as c3, 
          (select student_id2 from students)
             as c4
        from 
          students as ref_8
        where subq_1.c0 >
-- 1518654001
 subq_1.c0))
