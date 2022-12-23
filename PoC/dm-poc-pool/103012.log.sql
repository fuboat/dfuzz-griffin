WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0, 
    ref_0.student_id as c1, 
    ref_0.student_id2 as c2, 
    ref_0.student_id2 as c3, 
    ref_0.student_id as c4
  from 
    students as ref_0
  where ref_0.student_id >=
-- 1991241042
 ref_0.student_id), 

jennifer_1 AS (select  
    ref_1.student_id2 as c0, 
    ref_1.student_id as c1
  from 
    students as ref_1
  where (1=1)), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_0.c0 as c3, 
    subq_1.c0 as c4, 
    subq_0.c0 as c5
  from 
    (select  
            ref_2.student_id2 as c0, 
            ref_2.student_id2 as c1
          from 
            students as ref_2
          where cast(null as TEXT) LIKE
-- 1255251761
 ref_2.student_id2) as subq_0
      inner join (select  
            ref_3.student_id as c0
          from 
            students as ref_3
              left join students as ref_4
                inner join students as ref_5
                on (ref_4.student_id >=
-- 1991241042
 ref_5.student_id)
              on (ref_3.student_id = ref_4.student_id )
          where (ref_5.student_id <
-- 891528784
 ref_5.student_id) 
            or (ref_5.student_id2 LIKE
-- 1255251761
 ref_4.student_id2)) as subq_1
      on (subq_1.c0 LIKE
-- 1827946632
 subq_1.c0)
  where subq_1.c0 >=
-- 1991241042
 subq_1.c0), 

jennifer_3 AS (select  
    case when ((ref_6.student_id <>
-- 1026201114
 ref_6.student_id) 
          or (ref_6.student_id !=
-- 757950880
 ref_6.student_id)) 
        or (ref_6.student_id LIKE
-- 1827946632
 ref_6.student_id) then ref_6.student_id else ref_6.student_id end
       as c0, 
    ref_6.student_id as c1, 
    ref_6.student_id2 as c2
  from 
    students as ref_6
  where (ref_6.student_id MOD
-- 1405097218
 ref_6.student_id) 
    or ((ref_6.student_id is not NULL) 
      or (ref_6.student_id LIKE
-- 610645107
 ref_6.student_id2))), 

jennifer_4 AS (select  
    subq_2.c9 as c0, 
    subq_2.c1 as c1
  from 
    (select  
          ref_7.student_id2 as c0, 
          ref_7.student_id as c1, 
          ref_7.student_id2 as c2, 
          ref_7.student_id2 as c3, 
          ref_7.student_id2 as c4, 
          ref_7.student_id2 as c5, 
          case when EXISTS (
              select  
                  ref_8.student_id as c0, 
                  ref_7.student_id2 as c1, 
                  ref_7.student_id as c2, 
                  ref_7.student_id as c3
                from 
                  students as ref_8
                where (ref_7.student_id <
-- 891528784
 ref_8.student_id) 
                  and (((1=1)) 
                    or ((ref_7.student_id LIKE
-- 610645107
 ref_7.student_id2) 
                      and (((ref_7.student_id <=
-- 2087770711
 ref_8.student_id) 
                          and (ref_8.student_id LIKE
-- 1827946632
 ref_8.student_id)) 
                        and ((select student_id2 from students)
                             LIKE
-- 656184096
 ref_8.student_id))))) then ref_7.student_id2 else ref_7.student_id2 end
             as c6, 
          ref_7.student_id as c7, 
          ref_7.student_id2 as c8, 
          ref_7.student_id as c9, 
          case when EXISTS (
              select  
                  (select student_id from students)
                     as c0, 
                  ref_9.student_id2 as c1, 
                  ref_7.student_id2 as c2, 
                  ref_7.student_id as c3, 
                  ref_9.student_id2 as c4
                from 
                  students as ref_9
                where ref_9.student_id MOD
-- 1405097218
 ref_7.student_id) then ref_7.student_id2 else ref_7.student_id2 end
             as c10, 
          ref_7.student_id2 as c11
        from 
          students as ref_7
        where ((ref_7.student_id <
-- 891528784
 ref_7.student_id) 
            and ((1=1))) 
          or ((select student_id from students)
               <
-- 891528784
 ref_7.student_id)) as subq_2
  where (EXISTS (
      select  
          ref_10.student_id2 as c0, 
          subq_2.c6 as c1, 
          subq_2.c10 as c2, 
          subq_2.c2 as c3, 
          ref_10.student_id2 as c4, 
          subq_2.c5 as c5, 
          (select student_id2 from students)
             as c6, 
          subq_2.c6 as c7, 
          ref_10.student_id2 as c8, 
          subq_2.c0 as c9, 
          subq_2.c11 as c10, 
          subq_2.c3 as c11, 
          subq_2.c9 as c12, 
          ref_10.student_id as c13, 
          subq_2.c7 as c14, 
          ref_10.student_id as c15, 
          86 as c16
        from 
          students as ref_10
        where subq_2.c9 =
-- 47830643
 case when ref_10.student_id ==
-- 158535326
 subq_2.c1 then (select student_id from students)
               else (select student_id from students)
               end
            )) 
    or (subq_2.c0 LIKE
-- 1255251761
 subq_2.c8)), 

jennifer_5 AS (select  
    subq_3.c1 as c0, 
    subq_3.c2 as c1, 
    subq_3.c2 as c2, 
    subq_3.c1 as c3, 
    subq_3.c1 as c4, 
    (select student_id2 from students)
       as c5, 
    subq_3.c3 as c6, 
    subq_3.c3 as c7
  from 
    (select  
          ref_12.student_id2 as c0, 
          ref_11.student_id as c1, 
          ref_12.student_id as c2, 
          84 as c3
        from 
          students as ref_11
            inner join students as ref_12
            on ((ref_11.student_id2 LIKE
-- 1255251761
 cast(null as TEXT)) 
                and (ref_11.student_id LIKE
-- 1827946632
 ref_11.student_id))
        where ref_12.student_id <=
-- 2087770711
 ref_11.student_id) as subq_3
  where ((select student_id from students)
         LIKE
-- 610645107
 subq_3.c0) 
    and (((subq_3.c2 =
-- 47830643
 subq_3.c1) 
        and ((EXISTS (
            select  
                ref_13.student_id as c0, 
                ref_13.student_id2 as c1, 
                subq_3.c0 as c2, 
                35 as c3, 
                18 as c4, 
                ref_13.student_id2 as c5, 
                ref_13.student_id2 as c6, 
                subq_3.c3 as c7, 
                subq_3.c0 as c8, 
                subq_3.c1 as c9, 
                subq_3.c3 as c10, 
                9 as c11, 
                subq_3.c1 as c12, 
                subq_3.c3 as c13, 
                subq_3.c3 as c14, 
                subq_3.c1 as c15
              from 
                students as ref_13
              where subq_3.c0 LIKE
-- 1255251761
 subq_3.c0)) 
          and (((select student_id from students)
                 !=
-- 757950880
 subq_3.c2) 
            and (subq_3.c2 <
-- 891528784
 subq_3.c2)))) 
      or (subq_3.c2 ==
-- 158535326
 subq_3.c2)))
select  
    ref_17.c1 as c0, 
    ref_17.c1 as c1
  from 
    jennifer_2 as ref_14
        left join students as ref_15
            inner join jennifer_1 as ref_16
            on (ref_15.student_id = ref_16.c1 )
          inner join jennifer_5 as ref_17
            left join students as ref_18
            on (ref_17.c1 >
-- 976668784
 ref_17.c1)
          on ((select student_id2 from students)
                 is not NULL)
        on (ref_16.c1 is NULL)
      right join students as ref_19
        inner join jennifer_1 as ref_20
          inner join jennifer_4 as ref_21
          on (ref_20.c1 = ref_21.c0 )
        on (ref_19.student_id <>
-- 1026201114
 ref_21.c1)
      on (ref_14.c4 !=
-- 757950880
 ref_21.c1)
  where ref_21.c1 ==
-- 158535326
 ref_14.c4
