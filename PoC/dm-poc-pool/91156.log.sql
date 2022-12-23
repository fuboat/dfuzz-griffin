WITH 
jennifer_0 AS (select  
    subq_0.c4 as c0, 
    subq_0.c3 as c1
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id2 as c0, 
                  ref_0.student_id as c1, 
                  ref_0.student_id2 as c2
                from 
                  students as ref_1
                where ref_0.student_id LIKE
-- 1648609
 (select student_id from students)
                    ) then ref_0.student_id2 else ref_0.student_id2 end
             as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5
        from 
          students as ref_0
        where ref_0.student_id !=
-- 1591776790
 ref_0.student_id) as subq_0
  where subq_0.c1 MOD
-- 408671759
 case when subq_0.c0 LIKE
-- 689155066
 subq_0.c0 then case when subq_0.c0 is NULL then subq_0.c1 else subq_0.c1 end
         else case when subq_0.c0 is NULL then subq_0.c1 else subq_0.c1 end
         end
      )
select  
    subq_2.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    case when subq_2.c0 >
-- 1281957436
 cast(null as DOUBLE) then ref_2.c1 else ref_2.c1 end
       as c3, 
    cast(coalesce(subq_1.c0,
      subq_1.c0) as INT) as c4, 
    subq_2.c0 as c5, 
    subq_2.c0 as c6
  from 
    jennifer_0 as ref_2
        left join (select  
              99 as c0
            from 
              students as ref_3
            where EXISTS (
              select  
                  ref_3.student_id2 as c0
                from 
                  students as ref_4
                where EXISTS (
                  select  
                      ref_3.student_id as c0, 
                      (select student_id2 from students)
                         as c1, 
                      ref_4.student_id as c2, 
                      ref_3.student_id as c3, 
                      9 as c4, 
                      ref_5.c1 as c5
                    from 
                      jennifer_0 as ref_5
                    where ref_3.student_id2 is not NULL))) as subq_1
        on (ref_2.c0 is not NULL)
      inner join (select  
            ref_6.student_id as c0
          from 
            students as ref_6
          where ref_6.student_id <>
-- 336728279
 ref_6.student_id) as subq_2
      on ((subq_2.c0 =
-- 966488613
 (select student_id from students)
              ) 
          or (subq_2.c0 MOD
-- 408671759
 subq_2.c0))
  where (subq_2.c0 !=
-- 1591776790
 subq_2.c0) 
    and (((subq_2.c0 <>
-- 336728279
 subq_2.c0) 
        or ((((1<>1)) 
            and (subq_2.c0 >
-- 1281957436
 subq_2.c0)) 
          and (subq_2.c0 LIKE
-- 1648609
 subq_2.c0))) 
      or (subq_2.c0 is NULL))
