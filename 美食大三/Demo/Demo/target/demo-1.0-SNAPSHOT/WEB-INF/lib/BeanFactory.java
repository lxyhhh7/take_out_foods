package org.springframework.beans.factory;

/**
 * Bean工厂接口，定义获取Bean的规范
 */
public interface BeanFactory {
    <T> T getBean(String name, Class<T> requiredType) throws BeansException;
    Object getBean(String name) throws BeansException;
    boolean containsBean(String name);
    // 其他方法可根据需要扩展
}