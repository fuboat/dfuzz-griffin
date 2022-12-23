select  
  subq_1.c1 as c0, 
  subq_0.c0 as c1, 
  ref_0.student_id as c2, 
  case when EXISTS (
      select  
          ref_7.student_id as c0, 
          ref_9.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_5.student_id as c3, 
          subq_0.c0 as c4, 
          ref_0.student_id as c5
        from 
          students as ref_5
              right join students as ref_6
                right join students as ref_7
                on ((ref_6.student_id !=
-- 2003990922
 (select student_id from students)
                        ) 
                    and (ref_7.student_id2 is NULL))
              on (EXISTS (
                  select  
                      ref_0.student_id as c0, 
                      ref_0.student_id2 as c1, 
                      ref_5.student_id2 as c2, 
                      82 as c3, 
                      ref_6.student_id2 as c4
                    from 
                      students as ref_8
                    where subq_1.c8 =
-- 761337909
 cast(null as DOUBLE)))
            left join students as ref_9
              inner join students as ref_10
              on (cast(null as DOUBLE) ==
-- 1725243629
 ref_10.student_id)
            on (ref_7.student_id is NULL)
        where ((ref_6.student_id >=
-- 424270110
 subq_1.c8) 
            or ((select student_id2 from students)
                 is NULL)) 
          or ((select student_id2 from students)
               is not NULL)) then subq_0.c0 else subq_0.c0 end
     as c3, 
  ref_0.student_id as c4, 
  cast(coalesce(subq_1.c1,
    subq_1.c0) as TEXT) as c5, 
  subq_1.c4 as c6, 
  (select student_id from students)
     as c7, 
  case when ((1<>1)) 
      or (subq_1.c2 <=
-- 114082351
 subq_1.c5) then case when subq_1.c2 LIKE
-- 1199060927
 subq_1.c2 then subq_0.c0 else subq_0.c0 end
       else case when subq_1.c2 LIKE
-- 1199060927
 subq_1.c2 then subq_0.c0 else subq_0.c0 end
       end
     as c8, 
  cast(nullif(ref_0.student_id,
    cast(coalesce(subq_1.c5,
      subq_1.c2) as DOUBLE)) as DOUBLE) as c9, 
  REPEAT
-- 383550900
(
    cast(subq_0.c0 as TEXT),
    cast(subq_1.c4 as DOUBLE)) as c10, 
  subq_1.c7 as c11
from 
  students as ref_0
      left join (select  
            ref_1.student_id2 as c0
          from 
            students as ref_1
          where ref_1.student_id >
-- 1950660315
 ref_1.student_id) as subq_0
      on (EXISTS (
          select  
              subq_0.c0 as c0
            from 
              students as ref_2
            where ref_2.student_id MOD
-- 2124215032
 ref_0.student_id))
    inner join (select  
          ref_4.student_id2 as c0, 
          ref_4.student_id2 as c1, 
          ref_4.student_id as c2, 
          cast(coalesce(ref_3.student_id2,
            ref_3.student_id2) as TEXT) as c3, 
          ref_3.student_id as c4, 
          ref_4.student_id as c5, 
          ref_3.student_id2 as c6, 
          (select student_id2 from students)
             as c7, 
          ref_3.student_id as c8, 
          92 as c9
        from 
          students as ref_3
            inner join students as ref_4
            on (ref_4.student_id is not NULL)
        where ref_4.student_id2 is not NULL) as subq_1
    on ((select student_id from students)
           >=
-- 424270110
 case when ((select student_id from students)
                 LIKE
-- 1199060927
 subq_1.c2) 
            and ((cast(null as DOUBLE) !=
-- 2003990922
 subq_1.c5) 
              and ((subq_1.c0 LIKE
-- 1519686336
 subq_1.c4) 
                or ((subq_1.c5 !=
-- 2003990922
 subq_1.c8) 
                  or ((select student_id from students)
                       <>
-- 2045807655
 subq_1.c5)))) then subq_1.c4 else subq_1.c4 end
          )
where subq_1.c8 <=
-- 114082351
 subq_1.c2