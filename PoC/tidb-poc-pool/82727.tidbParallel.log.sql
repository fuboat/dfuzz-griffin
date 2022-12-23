WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0, 
    case when subq_0.c1 <=
-- 2040718861
 subq_0.c2 then subq_0.c0 else subq_0.c0 end
       as c1, 
    subq_0.c0 as c2, 
    subq_0.c1 as c3, 
    subq_0.c1 as c4, 
    case when subq_0.c0 &&
-- 1692812949
 subq_0.c0 then subq_0.c2 else subq_0.c2 end
       as c5, 
    subq_0.c1 as c6, 
    subq_0.c1 as c7, 
    subq_0.c1 as c8
  from 
    (select  
          70 as c0, 
          ref_2.xxxxxxxx as c1, 
          ref_2.xxxxxxxx as c2, 
          ref_4.student_id as c3
        from 
          students3 as ref_0
              right join students3 as ref_1
              on (ref_0.xxxxxxxx =
-- 328958449
 ref_0.xxxxxxxx)
            left join students3 as ref_2
                inner join students as ref_3
                on (ref_2.student_id4 = ref_3.student_id )
              inner join students as ref_4
              on (ref_2.xxxxxxxx >=
-- 1734415930
 ref_2.xxxxxxxx)
            on (ref_0.student_id4 = ref_3.student_id )
        where ((ref_4.student_id2 !=
-- 2052854602
 ref_0.ttt) 
            and (ref_0.xxxxxxxx ^
-- 1148917313
 ref_2.ttt)) 
          or (ref_2.xxxxxxxx XOR
-- 1043376243
 ref_3.student_id)) as subq_0
  where nullif(case when (select ttt from students3)
             LIKE
-- 2012422292
 VALUES
-- 1238386917
(
            subq_0.c0) then null else null end
        ,
      (select ttt from students3)
        ) <>
-- 868449659
 case when subq_0.c0 MOD
-- 1336573917
 subq_0.c2 then null else null end
      )
select  
    77 as c0
  from 
    (select  
            ref_5.c3 as c0, 
            ref_5.c0 as c1
          from 
            jennifer_0 as ref_5
          where (ref_5.c1 >
-- 1882322541
 ref_5.c1) 
            and ((select student_id3 from students)
                 is NULL)) as subq_1
      right join students3 as ref_6
          right join students3 as ref_7
            inner join jennifer_0 as ref_8
            on (ref_7.student_id4 &&
-- 2005525173
 ref_8.c7)
          on (ref_7.ttt is not NULL)
        left join (select  
              ref_9.student_id2 as c0, 
              ref_9.student_id as c1, 
              ref_9.student_id as c2, 
              ref_9.student_id as c3, 
              ref_9.student_id2 as c4, 
              (select student_id3 from students)
                 as c5
            from 
              students as ref_9
            where ((ref_9.student_id3 !=
-- 2052854602
 null) 
                or (EXISTS (
                  select  
                      ref_9.student_id as c0, 
                      (select student_id2 from students)
                         as c1, 
                      ref_9.student_id as c2, 
                      96 as c3, 
                      ref_9.student_id3 as c4, 
                      ref_10.c8 as c5
                    from 
                      jennifer_0 as ref_10
                    where EXISTS (
                      select  
                          ref_10.c3 as c0
                        from 
                          students as ref_11
                        where (((select ttt from students3)
                                 &
-- 807869899
 null) 
                            and (ref_9.student_id3 OR
-- 1956246677
 null)) 
                          and (ref_11.student_id AND
-- 82132043
 null))))) 
              and (((ref_9.student_id is not NULL) 
                  or ((1<>1))) 
                and ((EXISTS (
                    select  
                        (select student_id3 from students)
                           as c0, 
                        ref_12.c2 as c1, 
                        ref_12.c2 as c2, 
                        ref_12.c7 as c3, 
                        ref_9.student_id2 as c4
                      from 
                        jennifer_0 as ref_12
                      where (ref_12.c8 *
-- 1780391104
 (select ttt from students3)
                            ) 
                        and (ref_12.c8 &
-- 400889327
 ref_12.c3))) 
                  or (((ref_9.student_id2 !=
-- 498900178
 ref_9.student_id) 
                      and ((select xxxxxxxx from students3)
                           *
-- 556202568
 ref_9.student_id2)) 
                    or (ref_9.student_id OR
-- 1722900352
 null))))) as subq_2
        on ((1=1))
      on (EXISTS (
          select  
              ref_7.student_id4 as c0, 
              subq_1.c0 as c1, 
              ref_8.c5 as c2, 
              ref_6.student_id4 as c3, 
              ref_13.student_id3 as c4, 
              ref_6.xxxxxxxx as c5
            from 
              students as ref_13
            where ref_13.student_id3 is not NULL))
  where case when ref_8.c3 |
-- 266510489
 ref_7.xxxxxxxx then ref_8.c8 else ref_8.c8 end
       ||
-- 710214393
 (select xxxxxxxx from students3)
      
