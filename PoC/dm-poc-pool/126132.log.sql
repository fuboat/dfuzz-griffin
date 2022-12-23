WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0
  from 
    (select  
          case when (ref_0.xxxxxxxx is not NULL) 
              or (EXISTS (
                select  
                    ref_1.xxxxxxxx as c0, 
                    ref_1.xxxxxxxx as c1, 
                    ref_1.xxxxxxxx as c2, 
                    ref_1.xxxxxxxx as c3, 
                    ref_0.xxxxxxxx as c4
                  from 
                    students3 as ref_1
                  where ref_0.xxxxxxxx LIKE
-- 1033541468
 (select xxxxxxxx from students3)
                      )) then 54 else 54 end
             as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.xxxxxxxx as c4
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx is NULL) as subq_0
  where (subq_0.c0 LIKE
-- 1712171054
 subq_0.c0) 
    or (((subq_0.c0 <=
-- 76293255
 subq_0.c0) 
        or (85 MOD
-- 1299296835
 subq_0.c0)) 
      or (subq_0.c3 is NULL))), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    42 as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5, 
    (select student_id2 from students)
       as c6, 
    subq_1.c0 as c7
  from 
    (select  
          ref_5.student_id3 as c0
        from 
          students as ref_2
            left join students3 as ref_3
                inner join students3 as ref_4
                on (ref_4.xxxxxxxx LIKE
-- 1864272763
 (select student_id from students)
                      )
              inner join students as ref_5
              on (ref_4.xxxxxxxx is NULL)
            on (ref_3.xxxxxxxx LIKE
-- 1864272763
 ref_2.student_id3)
        where ExtractValue
-- 1775497886
(
            cast(ref_3.xxxxxxxx as TEXT),
            cast(ref_4.xxxxxxxx as TEXT)) is NULL) as subq_1
  where case when (subq_1.c0 is not NULL) 
        and (subq_1.c0 <>
-- 681079145
 subq_1.c0) then 43 else 43 end
       is NULL), 

jennifer_2 AS (select  
    subq_2.c1 as c0
  from 
    (select  
          ref_6.student_id3 as c0, 
          ref_6.student_id3 as c1, 
          ref_6.student_id3 as c2, 
          ref_6.student_id3 as c3
        from 
          students as ref_6
        where EXISTS (
          select  
              ref_7.xxxxxxxx as c0
            from 
              students3 as ref_7
            where (((1=1)) 
                and ((1=1))) 
              or (ref_6.student_id2 <
-- 1792762381
 ref_6.student_id))) as subq_2
  where subq_2.c2 is not NULL), 

jennifer_3 AS (select  
    ref_8.student_id2 as c0, 
    ref_8.student_id2 as c1, 
    ref_8.student_id as c2
  from 
    students as ref_8
  where (ref_8.student_id =
-- 2021912843
 ref_8.student_id3) 
    and (ref_8.student_id2 !=
-- 640711981
 ref_8.student_id)), 

jennifer_4 AS (select  
    ref_9.student_id2 as c0
  from 
    students as ref_9
  where ref_9.student_id2 >=
-- 947921995
 ref_9.student_id3)
select  
    ref_10.xxxxxxxx as c0
  from 
    students3 as ref_10
                left join students as ref_11
                on (ref_11.student_id2 is not NULL)
              inner join students as ref_12
                  inner join jennifer_2 as ref_13
                  on (((ref_12.student_id2 =
-- 2021912843
 ref_12.student_id2) 
                        or (ref_12.student_id2 LIKE
-- 23062189
 cast(null as TEXT))) 
                      or ((ref_12.student_id LIKE
-- 23062189
 cast(null as TEXT)) 
                        and (ref_12.student_id3 >=
-- 947921995
 ref_13.c0)))
                inner join jennifer_0 as ref_14
                on ((select student_id from students)
                       <>
-- 681079145
 ref_12.student_id2)
              on (63 is NULL)
            inner join students as ref_15
            on (ref_11.student_id >
-- 1055026196
 ref_13.c0)
          left join students as ref_16
          on ((select xxxxxxxx from students3)
                 is NULL)
        right join jennifer_2 as ref_17
        on (ref_10.xxxxxxxx is not NULL)
      right join jennifer_3 as ref_18
        inner join jennifer_4 as ref_19
        on (ref_18.c1 >
-- 1055026196
 ref_19.c0)
      on ((ref_10.xxxxxxxx is NULL) 
          or (ref_13.c0 is not NULL))
  where ref_12.student_id2 >=
-- 947921995
 ref_11.student_id3
