select  
  ref_3.student_id as c0, 
  ref_2.student_id4 as c1, 
  case when cast(nullif(ref_16.student_id,
        ref_19.student_id3) as INT) MOD
-- 1365180540
 ref_17.student_id2 then ref_18.student_id4 else ref_18.student_id4 end
     as c2, 
  ref_8.xxxxxxxx as c3, 
  ref_16.student_id2 as c4
from 
  (select  
            ref_0.student_id4 as c0
          from 
            students3 as ref_0
          where ref_0.student_id4 >=
-- 1350490027
 (select student_id4 from students3)
              ) as subq_0
      right join students3 as ref_1
            inner join students3 as ref_2
            on (ref_1.student_id4 <>
-- 1649760492
 ref_1.student_id4)
          inner join students as ref_3
            left join students as ref_4
            on (ref_3.student_id = ref_4.student_id )
          on (EXISTS (
              select  
                  ref_4.student_id3 as c0
                from 
                  students as ref_5
                where (ref_5.student_id2 =
-- 596516649
 ref_3.student_id3) 
                  or (EXISTS (
                    select  
                        19 as c0
                      from 
                        students as ref_6
                      where (ref_6.student_id3 MOD
-- 1365180540
 ref_5.student_id2) 
                        and (((select student_id4 from students3)
                               ==
-- 1189641421
 81) 
                          or (EXISTS (
                            select  
                                ref_1.student_id4 as c0
                              from 
                                students3 as ref_7
                              where (1<>1))))))))
        inner join students3 as ref_8
            inner join students as ref_9
              inner join students as ref_10
              on (ref_9.student_id = ref_10.student_id )
            on (ref_8.student_id4 = ref_9.student_id )
          inner join students3 as ref_11
            left join students as ref_12
              inner join students as ref_13
              on ((ref_13.student_id is NULL) 
                  or (EXISTS (
                    select  
                        ref_14.student_id3 as c0
                      from 
                        students as ref_14
                      where (ref_14.student_id2 is not NULL) 
                        or (ref_12.student_id2 MOD
-- 1365180540
 ref_14.student_id2))))
            on (ref_11.student_id4 = ref_13.student_id )
          on (ref_13.student_id2 <=
-- 719885386
 ref_13.student_id2)
        on ((1=1))
      on (subq_0.c0 = ref_4.student_id )
    inner join students as ref_15
        inner join students as ref_16
          inner join students as ref_17
            inner join students3 as ref_18
            on (ref_17.student_id2 ==
-- 1189641421
 ref_17.student_id3)
          on (ref_17.student_id =
-- 596516649
 ref_16.student_id2)
        on (ref_15.student_id = ref_18.student_id4 )
      right join students as ref_19
      on (ref_16.student_id = ref_19.student_id )
    on (EXISTS (
        select  
            ref_20.student_id4 as c0, 
            ref_19.student_id3 as c1, 
            39 as c2, 
            ref_1.xxxxxxxx as c3, 
            ref_4.student_id as c4
          from 
            students3 as ref_20
          where (1<>1)))
where EXISTS (
  select  
      ref_4.student_id as c0
    from 
      students as ref_21
    where (ref_21.student_id3 is NULL) 
      or (ref_10.student_id3 <
-- 424238335
 ref_12.student_id))