WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    ref_2.student_id as c1, 
    subq_0.c0 as c2
  from 
    students as ref_0
        right join students as ref_1
        on (ref_0.student_id = ref_1.student_id )
      left join students as ref_2
        inner join (select  
              ref_3.student_id as c0
            from 
              students as ref_3
            where ref_3.student_id2 is NULL) as subq_0
        on (EXISTS (
            select  
                ref_2.student_id as c0, 
                6 as c1, 
                subq_0.c0 as c2, 
                (select student_id from students)
                   as c3, 
                84 as c4, 
                ref_4.student_id as c5, 
                ref_2.student_id2 as c6, 
                ref_4.student_id as c7
              from 
                students as ref_4
              where (select student_id2 from students)
                   is not NULL))
      on (ref_1.student_id =
-- 965234660
 ref_1.student_id)
  where ref_0.student_id2 is NULL), 

jennifer_1 AS (select  
    subq_1.c14 as c0
  from 
    (select  
          ref_5.student_id as c0, 
          ref_5.student_id as c1, 
          ref_5.student_id as c2, 
          (select student_id2 from students)
             as c3, 
          ref_5.student_id as c4, 
          ref_5.student_id2 as c5, 
          ref_5.student_id2 as c6, 
          case when EXISTS (
              select  
                  (select student_id2 from students)
                     as c0, 
                  ref_6.student_id2 as c1, 
                  ref_6.student_id as c2, 
                  ref_5.student_id2 as c3, 
                  28 as c4, 
                  ref_5.student_id2 as c5, 
                  ref_6.student_id2 as c6, 
                  ref_6.student_id as c7, 
                  ref_5.student_id as c8, 
                  ref_6.student_id2 as c9, 
                  ref_6.student_id as c10, 
                  ref_6.student_id2 as c11, 
                  ref_5.student_id as c12, 
                  ref_5.student_id as c13, 
                  ref_6.student_id as c14, 
                  ref_6.student_id as c15, 
                  ref_6.student_id as c16
                from 
                  students as ref_6
                where (ref_5.student_id LIKE
-- 590721820
 ref_6.student_id) 
                  and (ref_5.student_id !=
-- 593441089
 ref_6.student_id)) then ref_5.student_id2 else ref_5.student_id2 end
             as c7, 
          ref_5.student_id2 as c8, 
          ref_5.student_id2 as c9, 
          ref_5.student_id as c10, 
          (select student_id from students)
             as c11, 
          ref_5.student_id2 as c12, 
          ref_5.student_id2 as c13, 
          ref_5.student_id2 as c14, 
          ref_5.student_id as c15, 
          ref_5.student_id2 as c16, 
          ref_5.student_id2 as c17, 
          ref_5.student_id2 as c18, 
          ref_5.student_id2 as c19, 
          ref_5.student_id as c20
        from 
          students as ref_5
        where ref_5.student_id <=
-- 657129085
 ref_5.student_id) as subq_1
  where case when subq_1.c7 is NULL then subq_1.c1 else subq_1.c1 end
       =
-- 965234660
 case when (subq_1.c11 =
-- 965234660
 SUBSTRING
-- 1854894461
(
            cast(subq_1.c15 as DOUBLE))) 
        or (((EXISTS (
              select  
                  ref_7.student_id2 as c0
                from 
                  students as ref_7
                where (((1<>1)) 
                    or ((((subq_1.c1 LIKE
-- 590721820
 ref_7.student_id) 
                          and ((subq_1.c20 !=
-- 593441089
 subq_1.c11) 
                            and ((subq_1.c6 is not NULL) 
                              or ((((1<>1)) 
                                  or ((1<>1))) 
                                and (ref_7.student_id2 is NULL))))) 
                        or (((1=1)) 
                          and ((1=1)))) 
                      and (subq_1.c10 <>
-- 335612604
 subq_1.c0))) 
                  or (((1=1)) 
                    and (subq_1.c15 !=
-- 593441089
 cast(null as DOUBLE))))) 
            or (subq_1.c16 is not NULL)) 
          or (subq_1.c0 is not NULL)) then case when EXISTS (
          select  
              subq_1.c7 as c0, 
              subq_1.c7 as c1
            from 
              students as ref_8
            where subq_1.c2 LIKE
-- 1647190800
 subq_1.c9) then subq_1.c15 else subq_1.c15 end
         else case when EXISTS (
          select  
              subq_1.c7 as c0, 
              subq_1.c7 as c1
            from 
              students as ref_8
            where subq_1.c2 LIKE
-- 1647190800
 subq_1.c9) then subq_1.c15 else subq_1.c15 end
         end
      )
select  
    ref_14.c0 as c0, 
    ref_9.student_id as c1
  from 
    students as ref_9
      right join jennifer_0 as ref_10
          inner join jennifer_1 as ref_11
                  left join jennifer_0 as ref_12
                  on (ref_12.c2 MOD
-- 1270186431
 ref_12.c1)
                inner join students as ref_13
                on ((select student_id from students)
                       is NULL)
              inner join jennifer_0 as ref_14
              on (ref_13.student_id = ref_14.c0 )
            right join students as ref_15
            on (ref_13.student_id LIKE
-- 590721820
 ref_15.student_id)
          on (ref_10.c2 = ref_12.c0 )
        right join (select  
                ref_16.c0 as c0, 
                ref_16.c0 as c1, 
                ref_16.c0 as c2, 
                ref_16.c0 as c3, 
                ref_16.c0 as c4, 
                ref_16.c0 as c5, 
                ref_16.c0 as c6
              from 
                jennifer_1 as ref_16
              where ref_16.c0 is not NULL) as subq_2
          right join students as ref_17
          on (subq_2.c2 is not NULL)
        on ((1=1))
      on (ref_15.student_id >=
-- 335486058
 ref_13.student_id)
  where subq_2.c6 LIKE
-- 680720613
 ref_14.c2
