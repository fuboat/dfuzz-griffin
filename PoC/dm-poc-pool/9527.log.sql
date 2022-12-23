WITH 
jennifer_0 AS (select  
    subq_1.c1 as c0
  from 
    (select  
          subq_0.c1 as c0, 
          subq_0.c1 as c1, 
          (select student_id from students)
             as c2, 
          subq_0.c0 as c3, 
          subq_0.c0 as c4
        from 
          (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id as c1
              from 
                students as ref_0
              where ref_0.student_id is not NULL) as subq_0
        where (subq_0.c1 <
-- 1794027639
 cast(null as DOUBLE)) 
          or (subq_0.c0 LIKE
-- 1371195941
 cast(null as DOUBLE))) as subq_1
  where subq_1.c1 >=
-- 869635587
 (select student_id from students)
      ), 

jennifer_1 AS (select  
    subq_2.c2 as c0, 
    subq_2.c4 as c1, 
    subq_2.c5 as c2, 
    subq_2.c4 as c3, 
    subq_2.c0 as c4, 
    subq_2.c4 as c5, 
    subq_2.c0 as c6
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id2 as c1, 
          ref_1.student_id2 as c2, 
          ref_1.student_id2 as c3, 
          case when ((ref_1.student_id2 is NULL) 
                or ((ref_1.student_id ==
-- 1299707540
 ref_1.student_id) 
                  or ((EXISTS (
                      select  
                          ref_1.student_id as c0, 
                          ref_1.student_id as c1, 
                          ref_2.student_id as c2, 
                          ref_1.student_id as c3
                        from 
                          students as ref_2
                        where (1<>1))) 
                    or (EXISTS (
                      select  
                          ref_3.student_id2 as c0, 
                          ref_3.student_id as c1, 
                          ref_3.student_id2 as c2
                        from 
                          students as ref_3
                        where ((cast(null as TEXT) LIKE
-- 1233530952
 ref_3.student_id2) 
                            or ((1=1))) 
                          and (ref_1.student_id >=
-- 869635587
 ref_3.student_id)))))) 
              or ((ref_1.student_id >
-- 1262129793
 ref_1.student_id) 
                and (ref_1.student_id is not NULL)) then ref_1.student_id else ref_1.student_id end
             as c4, 
          ref_1.student_id as c5
        from 
          students as ref_1
        where ref_1.student_id >=
-- 869635587
 ref_1.student_id) as subq_2
  where case when subq_2.c4 <
-- 1794027639
 subq_2.c5 then case when subq_2.c5 >
-- 1262129793
 subq_2.c4 then subq_2.c5 else subq_2.c5 end
         else case when subq_2.c5 >
-- 1262129793
 subq_2.c4 then subq_2.c5 else subq_2.c5 end
         end
       ==
-- 1299707540
 subq_2.c4), 

jennifer_2 AS (select  
    subq_3.c0 as c0, 
    subq_3.c0 as c1
  from 
    (select  
          ref_4.student_id2 as c0, 
          ref_4.student_id as c1, 
          85 as c2
        from 
          students as ref_4
        where (ref_4.student_id is NULL) 
          and ((((1<>1)) 
              or (ref_4.student_id is not NULL)) 
            or ((ref_4.student_id >
-- 1262129793
 ref_4.student_id) 
              or (ref_4.student_id LIKE
-- 1075156181
 ref_4.student_id)))) as subq_3
  where (1=1))
select  
    ref_8.student_id as c0, 
    subq_4.c0 as c1, 
    UNIX_TIMESTAMP
-- 601110799
(
      cast(CONCAT
-- 509643566
(
        cast(ref_8.student_id2 as TEXT),
        cast(ref_8.student_id2 as TEXT)) as TEXT)) as c2, 
    ref_8.student_id2 as c3, 
    ref_8.student_id2 as c4
  from 
    (select  
            ref_6.c0 as c0
          from 
            students as ref_5
                left join jennifer_0 as ref_6
                on (ref_6.c0 !=
-- 1668794409
 ref_6.c0)
              inner join jennifer_1 as ref_7
              on ((ref_7.c1 MOD
-- 203684112
 ref_7.c1) 
                  or ((1<>1)))
          where (1<>1)) as subq_4
      left join students as ref_8
      on (subq_4.c0 MOD
-- 203684112
 ref_8.student_id)
  where ref_8.student_id <>
-- 427107603
 ref_8.student_id
