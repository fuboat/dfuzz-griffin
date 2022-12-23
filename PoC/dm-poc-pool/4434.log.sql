WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c4 as c1, 
    subq_0.c4 as c2, 
    subq_0.c5 as c3, 
    case when (subq_0.c2 <=
-- 1278904093
 subq_0.c2) 
        and (subq_0.c1 ==
-- 73073872
 subq_0.c1) then subq_0.c1 else subq_0.c1 end
       as c4
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3, 
          23 as c4, 
          ref_0.student_id2 as c5
        from 
          students as ref_0
        where (1<>1)) as subq_0
  where (select student_id from students)
       =
-- 1797311220
 case when ((1=1)) 
        or (subq_0.c0 is NULL) then subq_0.c3 else subq_0.c3 end
      ), 

jennifer_1 AS (select  
    ref_1.student_id2 as c0, 
    ref_1.student_id2 as c1, 
    ref_1.student_id2 as c2, 
    64 as c3, 
    ref_1.student_id2 as c4, 
    ref_1.student_id2 as c5, 
    (select student_id2 from students)
       as c6, 
    LEN
-- 952856637
(
      cast(ref_1.student_id as DOUBLE)) as c7, 
    ref_1.student_id2 as c8, 
    ref_1.student_id2 as c9, 
    ref_1.student_id2 as c10
  from 
    students as ref_1
  where ref_1.student_id2 LIKE
-- 1206124925
 ref_1.student_id), 

jennifer_2 AS (select  
    83 as c0, 
    cast(coalesce(subq_1.c2,
      subq_1.c2) as TEXT) as c1, 
    subq_1.c0 as c2, 
    subq_1.c3 as c3
  from 
    (select  
          ref_2.student_id2 as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id2 as c2, 
          ref_2.student_id2 as c3
        from 
          students as ref_2
        where (ref_2.student_id >
-- 593970942
 ref_2.student_id) 
          and ((1=1))) as subq_1
  where subq_1.c1 <
-- 1597455299
 case when ((subq_1.c0 is NULL) 
          or ((subq_1.c0 LIKE
-- 1206124925
 subq_1.c1) 
            and (subq_1.c1 MOD
-- 141108157
 subq_1.c1))) 
        or (subq_1.c1 >=
-- 1816571866
 subq_1.c1) then subq_1.c1 else subq_1.c1 end
      ), 

jennifer_3 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1
  from 
    (select  
          ref_3.student_id2 as c0, 
          40 as c1, 
          case when (EXISTS (
                select  
                    ref_4.student_id2 as c0, 
                    ref_4.student_id as c1, 
                    ref_3.student_id2 as c2, 
                    ref_3.student_id as c3
                  from 
                    students as ref_4
                  where ref_4.student_id2 LIKE
-- 1206124925
 ref_4.student_id)) 
              or (EXISTS (
                select  
                    ref_3.student_id2 as c0, 
                    ref_5.student_id2 as c1, 
                    (select student_id from students)
                       as c2, 
                    ref_5.student_id2 as c3, 
                    ref_5.student_id2 as c4, 
                    ref_5.student_id as c5, 
                    ref_3.student_id as c6, 
                    ref_5.student_id2 as c7, 
                    14 as c8, 
                    ref_5.student_id as c9, 
                    ref_3.student_id2 as c10, 
                    ref_3.student_id as c11, 
                    ref_5.student_id as c12, 
                    ref_5.student_id2 as c13, 
                    ref_3.student_id as c14, 
                    90 as c15, 
                    ref_3.student_id2 as c16
                  from 
                    students as ref_5
                  where ref_5.student_id ==
-- 73073872
 ref_3.student_id)) then (select student_id from students)
               else (select student_id from students)
               end
             as c2, 
          ref_3.student_id as c3
        from 
          students as ref_3
        where (1<>1)) as subq_2
  where (((((1<>1)) 
          or (subq_2.c2 is not NULL)) 
        and (subq_2.c2 <
-- 1597455299
 subq_2.c2)) 
      or (subq_2.c2 !=
-- 359744791
 subq_2.c3)) 
    or (subq_2.c2 >=
-- 1816571866
 subq_2.c2))
select  
    ref_12.student_id as c0
  from 
    jennifer_0 as ref_6
          left join students as ref_7
          on ((ref_6.c0 LIKE
-- 1476494114
 ref_7.student_id2) 
              and (ref_6.c0 >=
-- 1816571866
 ref_6.c0))
        inner join students as ref_8
          right join students as ref_9
          on (ref_8.student_id MOD
-- 141108157
 ref_9.student_id)
        on (ref_6.c4 is NULL)
      inner join jennifer_3 as ref_10
        right join jennifer_0 as ref_11
          inner join students as ref_12
          on (((ref_11.c0 =
-- 1797311220
 ref_12.student_id) 
                and ((1=1))) 
              and (ref_12.student_id2 LIKE
-- 1206124925
 ref_11.c4))
        on (ref_11.c0 =
-- 1797311220
 ref_12.student_id)
      on (ref_11.c0 >=
-- 1816571866
 ref_6.c4)
  where ref_12.student_id !=
-- 359744791
 ref_8.student_id
