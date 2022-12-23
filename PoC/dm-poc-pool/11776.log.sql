WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id2 as c0
                from 
                  students as ref_1
                where ((1<>1)) 
                  or (ref_0.student_id2 LIKE
-- 606868606
 ref_0.student_id)) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ref_0.student_id is not NULL) as subq_0
  where subq_0.c0 LIKE
-- 1169638149
 cast(nullif(LCASE
-- 1510607118
(
        cast(case when subq_0.c0 MOD
-- 723586407
 subq_0.c0 then case when (subq_0.c0 MOD
-- 723586407
 subq_0.c0) 
              and (subq_0.c0 is not NULL) then (select student_id2 from students)
               else (select student_id2 from students)
               end
             else case when (subq_0.c0 MOD
-- 723586407
 subq_0.c0) 
              and (subq_0.c0 is not NULL) then (select student_id2 from students)
               else (select student_id2 from students)
               end
             end
           as TEXT)),
      case when subq_0.c0 is NULL then (select student_id2 from students)
           else (select student_id2 from students)
           end
        ) as TEXT))
select  
    subq_1.c3 as c0, 
    subq_2.c2 as c1, 
    subq_2.c3 as c2, 
    case when subq_1.c0 is not NULL then subq_1.c2 else subq_1.c2 end
       as c3, 
    subq_1.c1 as c4, 
    subq_2.c0 as c5, 
    subq_2.c5 as c6, 
    subq_1.c0 as c7, 
    subq_1.c0 as c8, 
    subq_1.c2 as c9, 
    subq_2.c11 as c10, 
    subq_1.c2 as c11, 
    subq_1.c1 as c12
  from 
    (select  
            ref_2.student_id as c0, 
            ref_3.c3 as c1, 
            ref_4.c0 as c2, 
            ref_2.student_id as c3
          from 
            students as ref_2
                left join jennifer_0 as ref_3
                on (ref_3.c1 >
-- 817126916
 ref_2.student_id)
              right join jennifer_0 as ref_4
              on (((ref_3.c4 LIKE
-- 1169638149
 ref_2.student_id2) 
                    and ((1=1))) 
                  and (ref_2.student_id2 LIKE
-- 606868606
 ref_3.c0))
          where (ref_4.c3 >
-- 817126916
 (select student_id from students)
                ) 
            and (ref_4.c4 <
-- 293887285
 cast(null as DOUBLE))) as subq_1
      inner join (select  
            ref_5.student_id as c0, 
            ref_5.student_id2 as c1, 
            ref_5.student_id as c2, 
            ref_5.student_id2 as c3, 
            ref_5.student_id as c4, 
            ref_5.student_id as c5, 
            ref_5.student_id2 as c6, 
            ref_5.student_id as c7, 
            ref_5.student_id as c8, 
            23 as c9, 
            ref_5.student_id as c10, 
            ref_5.student_id as c11
          from 
            students as ref_5
          where ref_5.student_id <
-- 293887285
 (select student_id from students)
              ) as subq_2
      on (subq_1.c0 = subq_2.c0 )
  where subq_2.c11 <=
-- 1200450312
 subq_2.c7
