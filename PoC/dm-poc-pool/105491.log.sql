select  
  (select student_id from students)
     as c0
from 
  (select  
              ref_0.student_id as c0
            from 
              students as ref_0
            where ref_0.student_id !=
-- 472915135
 ref_0.student_id) as subq_0
        inner join students as ref_1
          left join students as ref_2
            right join students as ref_3
                inner join students as ref_4
                  left join students as ref_5
                  on ((ref_5.student_id !=
-- 472915135
 ref_4.student_id) 
                      or (ref_5.student_id !=
-- 472915135
 ref_5.student_id))
                on (ref_3.student_id ==
-- 2020956582
 ref_3.student_id)
              inner join students as ref_6
                inner join students as ref_7
                on (((ref_6.student_id2 is not NULL) 
                      and ((1=1))) 
                    and (ref_7.student_id2 LIKE
-- 1674199113
 ref_6.student_id))
              on (((1<>1)) 
                  and (68 is not NULL))
            on (ref_2.student_id2 is not NULL)
          on (ref_2.student_id =
-- 1414742854
 ref_7.student_id)
        on ((40 is NULL) 
            and ((subq_0.c0 =
-- 1414742854
 ref_4.student_id) 
              and (ref_3.student_id MOD
-- 147489676
 ref_2.student_id)))
      inner join (select  
            ref_10.student_id as c0, 
            ref_10.student_id2 as c1, 
            ref_9.student_id as c2
          from 
            students as ref_8
                left join students as ref_9
                on ((1<>1))
              right join students as ref_10
              on ((ref_8.student_id2 is not NULL) 
                  or (ref_9.student_id !=
-- 472915135
 ref_9.student_id))
          where ((select student_id from students)
                 is not NULL) 
            or ((((ref_9.student_id is NULL) 
                  or ((((EXISTS (
                          select  
                              (select student_id2 from students)
                                 as c0, 
                              ref_9.student_id2 as c1, 
                              ref_8.student_id as c2, 
                              ref_9.student_id as c3, 
                              ref_8.student_id2 as c4, 
                              ref_11.student_id2 as c5
                            from 
                              students as ref_11
                            where ref_9.student_id >=
-- 277228203
 ref_9.student_id)) 
                        and (ref_10.student_id LIKE
-- 111991341
 ref_10.student_id2)) 
                      or (((1=1)) 
                        or ((((1<>1)) 
                            or (ref_9.student_id is not NULL)) 
                          or ((1=1))))) 
                    and ((1<>1)))) 
                and (EXISTS (
                  select  
                      ref_12.student_id as c0, 
                      ref_12.student_id2 as c1, 
                      ref_9.student_id2 as c2, 
                      ref_10.student_id2 as c3, 
                      ref_9.student_id as c4
                    from 
                      students as ref_12
                    where EXISTS (
                      select  
                          ref_12.student_id as c0, 
                          ref_8.student_id as c1, 
                          ref_9.student_id as c2
                        from 
                          students as ref_13
                        where ref_9.student_id2 is NULL)))) 
              or ((select student_id from students)
                   is NULL))) as subq_1
      on (((ref_4.student_id MOD
-- 147489676
 ref_5.student_id) 
            and ((subq_1.c0 <>
-- 657956909
 ref_3.student_id) 
              and (ref_3.student_id >=
-- 277228203
 ref_6.student_id))) 
          or (subq_1.c2 !=
-- 472915135
 ref_3.student_id))
    left join students as ref_14
    on ((1=1))
where ref_1.student_id =
-- 1414742854
 ref_5.student_id