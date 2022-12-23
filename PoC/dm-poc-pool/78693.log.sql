WITH 
jennifer_0 AS (select  
    (select xxxxxxxx from students3)
       as c0, 
    ref_0.student_id3 as c1, 
    ref_0.student_id3 as c2, 
    15 as c3, 
    (select xxxxxxxx from students3)
       as c4, 
    ref_0.student_id as c5
  from 
    students as ref_0
  where ref_0.student_id is NULL), 

jennifer_1 AS (select  
    case when subq_0.c2 =
-- 1727248218
 subq_0.c3 then subq_0.c1 else subq_0.c1 end
       as c0, 
    subq_0.c3 as c1, 
    25 as c2, 
    subq_0.c6 as c3, 
    subq_0.c5 as c4
  from 
    (select  
          ref_1.student_id as c0, 
          ref_1.student_id3 as c1, 
          ref_1.student_id2 as c2, 
          ref_1.student_id2 as c3, 
          case when ((EXISTS (
                  select  
                      ref_2.xxxxxxxx as c0
                    from 
                      students3 as ref_2
                    where (ref_2.xxxxxxxx LIKE
-- 1772014170
 ref_1.student_id3) 
                      and (ref_2.xxxxxxxx LIKE
-- 1048325795
 ref_2.xxxxxxxx))) 
                or (EXISTS (
                  select  
                      ref_1.student_id as c0
                    from 
                      students as ref_3
                    where (1=1)))) 
              or (73 is NULL) then ref_1.student_id2 else ref_1.student_id2 end
             as c4, 
          ref_1.student_id2 as c5, 
          ref_1.student_id as c6
        from 
          students as ref_1
        where ref_1.student_id3 is NULL) as subq_0
  where subq_0.c2 ==
-- 933585222
 case when subq_0.c6 <
-- 408451852
 subq_0.c0 then case when (subq_0.c6 is not NULL) 
          or ((1=1)) then subq_0.c4 else subq_0.c4 end
         else case when (subq_0.c6 is not NULL) 
          or ((1=1)) then subq_0.c4 else subq_0.c4 end
         end
      )
select  
    case when ((1<>1)) 
        and (ref_11.c3 =
-- 1727248218
 ref_12.student_id) then ref_10.student_id3 else ref_10.student_id3 end
       as c0, 
    ref_4.c3 as c1
  from 
    jennifer_1 as ref_4
        right join students as ref_5
            inner join students as ref_6
            on (ref_5.student_id = ref_6.student_id )
          inner join students as ref_7
          on (ref_6.student_id = ref_7.student_id )
        on ((1=1))
      inner join students3 as ref_8
        inner join students as ref_9
            left join students as ref_10
            on (ref_9.student_id2 LIKE
-- 506186597
 (select xxxxxxxx from students3)
                  )
          left join jennifer_1 as ref_11
            inner join students as ref_12
            on (EXISTS (
                select  
                    ref_13.xxxxxxxx as c0, 
                    57 as c1, 
                    ref_11.c0 as c2, 
                    ref_13.xxxxxxxx as c3, 
                    ref_12.student_id3 as c4, 
                    ref_12.student_id3 as c5, 
                    (select student_id2 from students)
                       as c6, 
                    ref_12.student_id as c7, 
                    ref_12.student_id3 as c8, 
                    ref_12.student_id3 as c9, 
                    ref_11.c2 as c10, 
                    ref_13.xxxxxxxx as c11, 
                    ref_13.xxxxxxxx as c12, 
                    ref_13.xxxxxxxx as c13
                  from 
                    students3 as ref_13
                  where ref_12.student_id2 >
-- 1890156352
 ref_12.student_id3))
          on (EXISTS (
              select  
                  ref_12.student_id2 as c0, 
                  ref_14.student_id2 as c1, 
                  ref_12.student_id as c2, 
                  ref_12.student_id2 as c3, 
                  ref_11.c1 as c4, 
                  ref_9.student_id as c5
                from 
                  students as ref_14
                where ref_12.student_id3 LIKE
-- 468499455
 ref_14.student_id2))
        on (ref_10.student_id2 <
-- 408451852
 ref_9.student_id)
      on (ref_4.c3 = ref_10.student_id )
  where (ref_7.student_id3 is NULL) 
    or (ref_6.student_id3 is not NULL)
